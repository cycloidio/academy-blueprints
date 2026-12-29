#!/usr/bin/env ruby
# Checks every setups/<git>/<cloud>/<stack>/setup.yaml, and the missions.yaml beside it, against the rules of
# setups/README.md, and the header of every mission it names against missions/README.md.
# Run from the repository's root: ruby scripts/check.rb
require "yaml"
Encoding.default_external = Encoding::UTF_8

errors = []
ACADEMY_TASKS = %w[tenantCreated runnerContainer].freeze
TASK_KEYS = %w[id title file academyTask].freeze
SOURCE_KEYS = %w[repository branch folder ownerTeam].freeze
BLUEPRINT_KEYS = %w[folder id name ownerTeam visibility whoCanDeploy test].freeze
TOP_KEYS = %w[format git cloud stack blueprintSources blueprints tasks].freeze
MISSIONS_TOP_KEYS = %w[format git cloud stack missions].freeze
MISSION_KEYS = %w[title for folder optional].freeze
TEAMS = ["Platform Team", "Development Team"].freeze
# The header of a mission.md, as a Cycloid workspace reads it (missions/README.md).
HEADER_KEYS = %w[format id name description outcome language duration_minutes audience requires checks optional by_hand docs].freeze
HEADER_REQUIRED = %w[format id name description outcome language duration_minutes checks].freeze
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

# The rules for a mission's file: a header a Cycloid workspace accepts, then the text, without its title.
def mission_errors(file, title, mission_ids)
  raw = File.read(file)
  parts = raw.split(/^---[ \t]*\n/, 3)
  unless raw.start_with?("---\n") && parts.size == 3
    return ["#{file}: does not start with a header between two --- lines"]
  end
  begin
    h = YAML.safe_load(parts[1])
  rescue Psych::Exception => e
    return ["#{file}: the header is not YAML (#{e.message})"]
  end
  return ["#{file}: the header is not a list of fields"] unless h.is_a?(Hash)
  found = []
  (h.keys - HEADER_KEYS).each { |k| found << "#{file}: unknown header field #{k}" }
  HEADER_REQUIRED.each { |k| found << "#{file}: the header has no #{k}" if h[k].nil? }
  found << "#{file}: format is not cycloid-mission/1" unless h["format"] == "cycloid-mission/1"
  id = File.basename(File.dirname(file))
  found << "#{file}: id is #{h["id"].inspect}, the folder says #{id}" unless h["id"] == id
  found << "#{file}: name is #{h["name"].inspect}, not the title #{title}" unless h["name"] == title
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
  found << "#{file}: the text repeats the title as a heading" if parts[2].lstrip.start_with?("# ")
  # The product draws the first numbered list as the mission's steps and puts the checks under its last step.
  lines = parts[2].lines
  steps = lines.each_index.select { |i| lines[i] =~ /\A\d+\. / }
  found << "#{file}: a part is a numbered heading, write it as a step of the list" if lines.any? { |l| l =~ /\A#+ \d+\. / }
  found << "#{file}: the text names a part, and the product draws steps" if parts[2] =~ /\b[Pp]art \d|\b[Tt]his part\b|\bparts are\b/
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

# The missions of each setup: missions.yaml beside setup.yaml, in the order they are walked, with the teams each is for.
mission_count = 0
written = []
mission_ids = Dir.glob("missions/*/*/mission.md").map { |f| File.basename(File.dirname(f)) }
setups.each do |setup|
  file = File.join(File.dirname(setup), "missions.yaml")
  unless File.file?(file)
    errors << "#{file} does not exist"
    next
  end
  m = YAML.load_file(file)
  (m.keys - MISSIONS_TOP_KEYS).each { |k| errors << "#{file}: unknown field #{k}" }
  errors << "#{file}: format is not 1" unless m["format"] == 1
  git, cloud, stack = file.split("/")[1, 3]
  { "git" => git, "cloud" => cloud, "stack" => stack }.each do |dim, key|
    errors << "#{file}: #{dim} is #{m[dim].inspect}, the path says #{key}" unless m[dim] == key
  end
  keys = ["any", git, cloud, stack, "#{cloud}-#{stack}"]
  missions = m["missions"] || []
  errors << "#{file}: no missions" if missions.empty?
  titles = {}
  missions.each do |mission|
    title = mission["title"].to_s
    (mission.keys - MISSION_KEYS).each { |k| errors << "#{file}: unknown field #{k} in mission #{title}" }
    errors << "#{file}: a mission has no title" if title.empty?
    errors << "#{file}: mission #{title} is listed twice" if titles[title]
    titles[title] = true
    teams = mission["for"]
    if !teams.is_a?(Array) || teams.empty?
      errors << "#{file}: mission #{title} has no team in for"
    else
      (teams - TEAMS).each { |t| errors << "#{file}: mission #{title} is for #{t}, not one of #{TEAMS.join(", ")}" }
    end
    unless [nil, true].include?(mission["optional"])
      errors << "#{file}: optional is true or absent, in mission #{title}"
    end
    mission_count += 1
    folder = mission["folder"]
    next unless folder
    parts = folder.split("/")
    text = File.join(folder, "mission.md")
    if parts.size != 3 || parts[0] != "missions"
      errors << "#{file}: #{folder} is not missions/<key>/<mission>"
    elsif !keys.include?(parts[1])
      errors << "#{file}: #{folder} is not for this setup (#{keys.join(", ")})"
    elsif !File.file?(text)
      errors << "#{file}: #{text} does not exist"
    else
      errors.concat(mission_errors(text, title, mission_ids))
      written << folder
    end
  end
  # The task that loads the missions is the text staff follow: it names every written mission in a table row,
  # in the order of this file, with the teams of this file.
  listed_here = missions.select { |x| x["folder"] }
  task = (YAML.load_file(setup)["tasks"] || []).find { |t| t["id"] == "missions" }
  if task.nil?
    errors << "#{setup}: no task missions, and #{file} lists written missions" unless listed_here.empty?
  elsif File.file?(task["file"].to_s)
    rows = File.read(task["file"]).lines
    at = listed_here.map do |x|
      i = rows.index { |l| l.include?("| #{x["title"]} |") }
      if i.nil?
        errors << "#{task["file"]}: no table row names the mission #{x["title"]}"
      elsif TEAMS.select { |t| rows[i].include?("`#{t}`") } != TEAMS & Array(x["for"])
        errors << "#{task["file"]}: the teams of #{x["title"]} are not those of #{file}"
      end
      i
    end.compact
    errors << "#{task["file"]}: the missions are not in the order of #{file}" unless at == at.sort
  end
  Dir.glob("missions/{#{keys.join(",")}}/*/mission.md").each do |text|
    dir = File.dirname(text)
    errors << "#{file}: #{dir} applies to this setup and is not listed" unless missions.any? { |x| x["folder"] == dir }
  end
end
(Dir.glob("missions/*/*/mission.md").map { |f| File.dirname(f) } - written).each do |dir|
  errors << "#{dir}: listed by no setup"
end

# A task file that no setup lists is text nobody reads.
listed = setups.flat_map { |f| (YAML.load_file(f)["tasks"] || []).map { |t| t["file"] } }
(Dir.glob("runbooks/**/*.md") - listed).each { |f| errors << "#{f}: listed by no setup" }

if errors.empty?
  puts "check: #{setups.size} setup(s), #{ids.size} Blueprint(s), #{mission_count} mission(s) of which #{written.uniq.size} written, all found"
else
  puts errors.uniq
  exit 1
end
