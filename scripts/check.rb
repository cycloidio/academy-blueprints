#!/usr/bin/env ruby
# Checks every setups/<git>/<cloud>/<stack>/setup.yaml against the rules of setups/README.md, and missions/list.yaml,
# its paths and its missions against those of missions/README.md.
# Run from the repository's root: ruby scripts/check.rb
require "yaml"
Encoding.default_external = Encoding::UTF_8

errors = []
ACADEMY_TASKS = %w[tenantCreated runnerContainer].freeze
TASK_KEYS = %w[id title file academyTask].freeze
SOURCE_KEYS = %w[repository branch folder ownerTeam].freeze
BLUEPRINT_KEYS = %w[folder id name ownerTeam visibility whoCanDeploy test].freeze
TOP_KEYS = %w[format git cloud stack blueprintSources blueprints tasks].freeze
LIST_KEYS = %w[format built_in missions].freeze
ENTRY_KEYS = %w[folder teams].freeze
TEAMS = ["Platform Team", "Development Team"].freeze
# The header of a mission.md, as a Cycloid workspace reads it (missions/README.md).
HEADER_KEYS = %w[format id name description outcome language duration_minutes audience requires checks optional by_hand docs].freeze
HEADER_REQUIRED = %w[format id name description outcome language duration_minutes checks].freeze
# A path is a mission.md whose header names other missions, in sections, in place of checks.
PATH_KEYS = %w[format id name description missions].freeze
SECTION_KEYS = %w[section ids].freeze
ROLES = %w[tenant_owner tenant_admin team_lead developer viewer].freeze
CHECK_KINDS = %w[confirm fact query quiz].freeze
FACTS = %w[
  runner_online provider_connected blueprint_ready environment_ready provider_linked repository_added
  scorecard_enabled deployed ran_action approval_held published_blueprint opened_blueprint_to_team invited_member
  upgraded_blueprint opened_resource opened_scorecard
].freeze

# Every Blueprint of the repository, by id: an id is unique.
ids = {}
Dir.glob("blueprints/**/blueprint.yaml").sort.each do |file|
  id = File.read(file)[/^id:\s*(\S+)/, 1]
  errors << "#{file}: no id" unless id
  errors << "#{file}: id #{id} is also in #{ids[id]}" if id && ids[id]
  ids[id] = File.dirname(file) if id
end

# The rules for the text of a task: plain Markdown, no raw HTML, no image, absolute links only.
def text_errors(file, body)
  found = []
  found << "#{file}: starts with front matter" if body.start_with?("---\n")
  prose = body.gsub(/```.*?```/m, "").gsub(/`[^`\n]*`/, "")
  found << "#{file}: holds an image" if prose =~ /!\[/
  found << "#{file}: holds raw HTML" if prose =~ %r{</?[a-zA-Z][^>\n]*>}
  found << "#{file}: names the walk log (#{prose[/\b[TG]\d+\b/]})" if prose =~ /\b[TG]\d+\b/
  prose.scan(/\]\(([^)\s]+)/).flatten.each do |link|
    found << "#{file}: link #{link} is not absolute" unless link.start_with?("https://")
  end
  found
end

# The header and the text of a mission.md, or what is wrong with it.
def read_mission(file)
  raw = File.read(file)
  parts = raw.split(/^---[ \t]*\n/, 3)
  unless raw.start_with?("---\n") && parts.size == 3
    return [nil, nil, "#{file}: does not start with a header between two --- lines"]
  end
  h = YAML.safe_load(parts[1])
  return [nil, nil, "#{file}: the header is not a list of fields"] unless h.is_a?(Hash)
  [h, parts[2], nil]
rescue Psych::Exception => e
  [nil, nil, "#{file}: the header is not YAML (#{e.message})"]
end

# The rules for a path: its header, and the missions it names, each once, in the order of the list.
def path_errors(file, h, listed)
  found = []
  (h.keys - PATH_KEYS).each { |k| found << "#{file}: unknown header field #{k} on a path" }
  PATH_KEYS.each { |k| found << "#{file}: the path has no #{k}" if h[k].nil? }
  found << "#{file}: format is not cycloid-mission/1" unless h["format"] == "cycloid-mission/1"
  id = File.basename(File.dirname(file))
  found << "#{file}: id is #{h["id"].inspect}, the folder says #{id}" unless h["id"] == id
  sections = h["missions"]
  unless sections.is_a?(Array) && !sections.empty? && sections.all? { |s| s.is_a?(Hash) && s["ids"].is_a?(Array) && !s["ids"].empty? }
    return found << "#{file}: missions is a list of sections, each with its ids"
  end
  sections.each do |s|
    (s.keys - SECTION_KEYS).each { |k| found << "#{file}: unknown field #{k} in a section" }
    found << "#{file}: a section has no title" if s["section"].to_s.empty?
  end
  named = sections.flat_map { |s| s["ids"] }
  named.uniq.each { |m| found << "#{file}: names #{m} twice" if named.count(m) > 1 }
  (named - listed).each { |m| found << "#{file}: names #{m}, not a mission of missions/list.yaml" }
  at = named.map { |m| listed.index(m) }.compact
  found << "#{file}: its missions are not in the order of missions/list.yaml" unless at == at.sort
  found
end

# The rules for a mission: a header a Cycloid workspace accepts, then the text, without its title.
def mission_errors(file, h, text, mission_ids)
  found = []
  (h.keys - HEADER_KEYS).each { |k| found << "#{file}: unknown header field #{k}" }
  HEADER_REQUIRED.each { |k| found << "#{file}: the header has no #{k}" if h[k].nil? }
  found << "#{file}: format is not cycloid-mission/1" unless h["format"] == "cycloid-mission/1"
  id = File.basename(File.dirname(file))
  found << "#{file}: id is #{h["id"].inspect}, the folder says #{id}" unless h["id"] == id
  found << "#{file}: optional is true or absent" unless [nil, true].include?(h["optional"])
  found << "#{file}: duration_minutes is not a number of minutes" unless h["duration_minutes"].is_a?(Integer)
  (Array(h["audience"]) - ROLES).each { |r| found << "#{file}: audience #{r} is not one of #{ROLES.join(", ")}" }
  Array(h["requires"]).each do |r|
    if !r.is_a?(Hash) || (r.keys - %w[fact mission]).any? || r.size != 1
      found << "#{file}: a prerequisite is one fact or one mission"
    elsif r["fact"] && !FACTS.include?(r["fact"])
      found << "#{file}: prerequisite fact #{r["fact"]} is not a known fact"
    elsif r["mission"] && !mission_ids.include?(r["mission"])
      found << "#{file}: prerequisite mission #{r["mission"]} is not a mission of this repository"
    end
  end
  checks = h["checks"]
  if !checks.is_a?(Array) || !checks.size.between?(1, 5)
    found << "#{file}: checks is a list of one to five checks"
  else
    seen = {}
    checks.each do |c|
      kinds = c.is_a?(Hash) ? c.keys & CHECK_KINDS : []
      cid = c.is_a?(Hash) ? c["id"].to_s : ""
      found << "#{file}: a check has no id" if cid.empty?
      found << "#{file}: check id #{cid} is listed twice" if seen[cid]
      seen[cid] = true
      found << "#{file}: check #{cid} has not exactly one of #{CHECK_KINDS.join(", ")}" unless kinds.size == 1
      found << "#{file}: check #{cid} is a quiz, and this repository keeps no answers" if kinds.include?("quiz")
      found << "#{file}: check #{cid} names #{c["fact"]}, not a known fact" if c.is_a?(Hash) && c["fact"] && !FACTS.include?(c["fact"])
      found << "#{file}: check #{cid} is a fact without a name" if c.is_a?(Hash) && c["fact"] && c["name"].to_s.empty?
    end
  end
  found << "#{file}: the text repeats the title as a heading" if text.lstrip.start_with?("# ")
  # The product draws the first numbered list as the mission's steps and puts the checks under its last step.
  lines = text.lines
  steps = lines.each_index.select { |i| lines[i] =~ /\A\d+\. / }
  found << "#{file}: a part is a numbered heading, write it as a step of the list" if lines.any? { |l| l =~ /\A#+ \d+\. / }
  found << "#{file}: the text names a part, and the product draws steps" if text =~ /\b[Pp]art \d|\b[Tt]his part\b|\bparts are\b/
  if steps.empty?
    found << "#{file}: the text has no numbered step"
  else
    found << "#{file}: a step has no bold title on its first line" unless steps.all? { |i| lines[i] =~ /\A\d+\. \*\*.+\*\*\s*\z/ }
    found << "#{file}: the steps are not numbered from 1 in order" unless steps.map { |i| lines[i].to_i } == (1..steps.size).to_a
    found << "#{file}: a heading splits the steps into two lists" if lines[steps.first..steps.last].any? { |l| l.start_with?("#") }
  end
  found
end

setups = Dir.glob("setups/*/*/*/setup.yaml").sort
errors << "no setups/<git>/<cloud>/<stack>/setup.yaml" if setups.empty?
(Dir.glob("setups/**/setup.yaml") - setups).each { |f| errors << "#{f}: not at setups/<git>/<cloud>/<stack>/" }

setups.each do |file|
  s = YAML.load_file(file)
  (s.keys - TOP_KEYS).each { |k| errors << "#{file}: unknown field #{k}" }
  errors << "#{file}: format is not 1" unless s["format"] == 1
  git, cloud, stack = file.split("/")[1, 3]
  { "git" => git, "cloud" => cloud, "stack" => stack }.each do |dim, key|
    errors << "#{file}: #{dim} is #{s[dim].inspect}, the path says #{key}" unless s[dim] == key
    errors << "#{file}: key #{key} is not lower-case letters, digits and hyphens" unless key =~ /\A[a-z0-9-]+\z/
  end

  sources = s["blueprintSources"] || []
  errors << "#{file}: no blueprintSources" if sources.empty?
  sources.each do |src|
    (src.keys - SOURCE_KEYS).each { |k| errors << "#{file}: unknown field #{k} in a source" }
    SOURCE_KEYS.each { |k| errors << "#{file}: a source has no #{k}" unless src[k] }
    errors << "#{file}: source #{src["folder"]} is not a folder" unless File.directory?(src["folder"].to_s)
  end
  folders = sources.map { |src| src["folder"] }

  blueprints = s["blueprints"] || []
  blueprints.each do |b|
    path = b["folder"].to_s
    (b.keys - BLUEPRINT_KEYS).each { |k| errors << "#{file}: unknown field #{k} in a Blueprint" }
    %w[folder id name ownerTeam visibility whoCanDeploy].each { |k| errors << "#{file}: a Blueprint has no #{k}" unless b[k] }
    errors << "#{file}: id #{b["id"]} is not the id of #{path}" unless ids[b["id"]] == path
    errors << "#{file}: #{path} has no blueprint.yaml" unless File.file?("#{path}/blueprint.yaml")
    errors << "#{file}: #{path} is not directly under one of the sources" unless folders.include?(File.dirname(path))
  end
  folders.each do |folder|
    Dir.glob("#{folder}/*/blueprint.yaml").each do |bp|
      dir = File.dirname(bp)
      errors << "#{file}: #{dir} is under a source and not listed in blueprints" unless blueprints.any? { |b| b["folder"] == dir }
    end
  end

  seen = {}
  text = ""
  tasks = s["tasks"] || []
  errors << "#{file}: no tasks" if tasks.empty?
  tasks.each do |t|
    (t.keys - TASK_KEYS).each { |k| errors << "#{file}: unknown field #{k} in task #{t["id"]}" }
    %w[id title file].each { |k| errors << "#{file}: a task has no #{k}" unless t[k] }
    id = t["id"].to_s
    errors << "#{file}: task id #{id} is not lower-case letters, digits and hyphens" unless id =~ /\A[a-z0-9-]+\z/
    errors << "#{file}: task id #{id} is listed twice" if seen[id]
    seen[id] = true
    if t["academyTask"] && !ACADEMY_TASKS.include?(t["academyTask"])
      errors << "#{file}: academyTask #{t["academyTask"]} is not one of #{ACADEMY_TASKS.join(", ")}"
    end
    f = t["file"].to_s
    unless File.file?(f)
      errors << "#{file}: #{f} does not exist"
      next
    end
    body = File.read(f)
    errors.concat(text_errors(f, body))
    text << body
  end
  ACADEMY_TASKS.each do |name|
    count = tasks.count { |t| t["academyTask"] == name }
    errors << "#{file}: #{count} tasks carry academyTask #{name}, expected 1" unless count == 1
  end
  folders.each { |folder| errors << "#{file}: no task names the source #{folder}" unless text.include?(folder) }
end

# The missions: one flat folder, and list.yaml, which a workspace is loaded from.
list_file = "missions/list.yaml"
files = Dir.glob("missions/**/mission.md").sort
files.each { |f| errors << "#{f}: not at missions/<mission>/mission.md" unless f.split("/").size == 3 }
paths = {}
names = {}
teams_of = {}
if !File.file?(list_file)
  errors << "#{list_file} does not exist"
else
  list = YAML.load_file(list_file)
  (list.keys - LIST_KEYS).each { |k| errors << "#{list_file}: unknown field #{k}" }
  errors << "#{list_file}: format is not 1" unless list["format"] == 1
  errors << "#{list_file}: built_in is false or absent" unless [nil, false].include?(list["built_in"])
  entries = list["missions"] || []
  errors << "#{list_file}: no missions" if entries.empty?
  headers = {}
  entries.each do |entry|
    folder = entry["folder"].to_s
    (entry.keys - ENTRY_KEYS).each { |k| errors << "#{list_file}: unknown field #{k} in #{folder}" }
    errors << "#{list_file}: #{folder.inspect} is not lower-case letters, digits and hyphens" unless folder =~ /\A[a-z0-9-]+\z/
    errors << "#{list_file}: #{folder} is listed twice" if headers.key?(folder)
    headers[folder] = nil
    teams_of[folder] = entry["teams"]
    file = "missions/#{folder}/mission.md"
    unless File.file?(file)
      errors << "#{list_file}: #{file} does not exist"
      next
    end
    h, text, wrong = read_mission(file)
    errors << wrong if wrong
    headers[folder] = [h, text] if h
  end
  paths = headers.select { |_, v| v && v[0].key?("missions") }.transform_values { |v| v[0] }
  listed = headers.keys - paths.keys
  errors << "#{list_file}: the paths do not come first" unless headers.keys.first(paths.size) == paths.keys
  paths.each do |id, h|
    errors << "#{list_file}: the path #{id} has teams, and a path shows to who sees one of its missions" if teams_of[id]
    errors.concat(path_errors("missions/#{id}/mission.md", h, listed))
  end
  listed.each do |id|
    teams = teams_of[id]
    if !teams.is_a?(Array) || teams.empty?
      errors << "#{list_file}: #{id} has no teams, and would show to everyone"
    else
      (teams - TEAMS).each { |t| errors << "#{list_file}: #{id} is for #{t}, not one of #{TEAMS.join(", ")}" }
    end
    next unless headers[id]
    h, text = headers[id]
    names[id] = h["name"].to_s
    errors.concat(mission_errors("missions/#{id}/mission.md", h, text, listed))
    in_a_path = paths.any? { |_, p| Array(p["missions"]).any? { |s| s.is_a?(Hash) && Array(s["ids"]).include?(id) } }
    errors << "#{list_file}: #{id} is in no path" unless in_a_path
  end
  (files.map { |f| File.dirname(f).delete_prefix("missions/") } - headers.keys).each do |id|
    errors << "missions/#{id}: not in #{list_file}"
  end
end

# Each setup has its path, missions/<stack>-<git>-<cloud>, and the task that loads the missions is the text staff
# follow: its table names every mission of that path, by section, in the same order and for the teams of the list.
setups.each do |setup|
  git, cloud, stack = setup.split("/")[1, 3]
  id = "#{stack}-#{git}-#{cloud}"
  path = paths[id]
  if path.nil?
    errors << "#{setup}: no path missions/#{id} in #{list_file}"
    next
  end
  task = (YAML.load_file(setup)["tasks"] || []).find { |t| t["id"] == "missions" }
  if task.nil?
    errors << "#{setup}: no task missions"
  elsif File.file?(task["file"].to_s)
    rows = File.read(task["file"]).lines.grep(/\A\| \d+\. /).map { |l| l.strip.split("|").map(&:strip).reject(&:empty?) }
    found = rows.map { |section, name, teams| [section, name, teams.to_s.scan(/`([^`]+)`/).flatten] }
    wanted = Array(path["missions"]).select { |s| s.is_a?(Hash) }.flat_map do |s|
      Array(s["ids"]).map { |m| [s["section"], names[m], TEAMS & Array(teams_of[m])] }
    end
    (wanted - found).each { |w| errors << "#{task["file"]}: no row reads #{w[0]}, #{w[1]}, #{w[2].join(" and ")}" }
    (found - wanted).each { |f| errors << "#{task["file"]}: the row of #{f[1]} is not in the path #{id}" }
    errors << "#{task["file"]}: the rows are not in the order of the path #{id}" if (wanted - found).empty? && (found - wanted).empty? && found != wanted
  end
end

# A task file that no setup lists is text nobody reads.
listed = setups.flat_map { |f| (YAML.load_file(f)["tasks"] || []).map { |t| t["file"] } }
(Dir.glob("runbooks/**/*.md") - listed).each { |f| errors << "#{f}: listed by no setup" }

if errors.empty?
  puts "check: #{setups.size} setup(s), #{ids.size} Blueprint(s), #{paths.size} path(s), #{names.size} mission(s), all found"
else
  puts errors.uniq
  exit 1
end
