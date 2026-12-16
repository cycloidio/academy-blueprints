#!/usr/bin/env ruby
# Checks every setups/<git>/<cloud>/<stack>/setup.yaml against the rules of setups/README.md.
# Run from the repository's root: ruby scripts/check.rb
require "yaml"
Encoding.default_external = Encoding::UTF_8

errors = []
ACADEMY_TASKS = %w[tenantCreated runnerContainer].freeze
TASK_KEYS = %w[id title file academyTask].freeze
SOURCE_KEYS = %w[repository branch folder ownerTeam].freeze
BLUEPRINT_KEYS = %w[folder id name ownerTeam visibility whoCanDeploy test].freeze
TOP_KEYS = %w[format git cloud stack blueprintSources blueprints tasks].freeze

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

# A task file that no setup lists is text nobody reads.
listed = setups.flat_map { |f| (YAML.load_file(f)["tasks"] || []).map { |t| t["file"] } }
(Dir.glob("runbooks/**/*.md") - listed).each { |f| errors << "#{f}: listed by no setup" }

if errors.empty?
  puts "check: #{setups.size} setup(s), #{ids.size} Blueprint(s), all found"
else
  puts errors.uniq
  exit 1
end
