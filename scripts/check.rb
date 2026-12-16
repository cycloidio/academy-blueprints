#!/usr/bin/env ruby
# Checks that every setups/<git>-<cloud>-<stack>/setup.yaml names things that exist.
# Run from the repository's root: ruby scripts/check.rb
require "yaml"
Encoding.default_external = Encoding::UTF_8

errors = []
values = YAML.load_file("setups/values.yaml")
dims = %w[git cloud stack]

# Every Blueprint of the repository, by id: an id is unique.
ids = {}
Dir.glob("blueprints/**/blueprint.yaml").sort.each do |file|
  id = File.read(file)[/^id:\s*(\S+)/, 1]
  errors << "#{file}: no id" unless id
  errors << "#{file}: id #{id} is also in #{ids[id]}" if id && ids[id]
  ids[id] = File.dirname(file) if id
end

# A variant file's name: any, one value, or <cloud>-<stack>.
def key_matches?(key, setup, values)
  return true if key == "any"
  %w[git cloud stack].each { |d| return setup[d] == key if values[d].key?(key) }
  key == "#{setup["cloud"]}-#{setup["stack"]}"
end

setups = Dir.glob("setups/*/setup.yaml").sort
errors << "no setups/*/setup.yaml" if setups.empty?
setups.each do |file|
  s = YAML.load_file(file)
  setup = s["setup"] || {}
  dims.each { |d| errors << "#{file}: unknown #{d} #{setup[d].inspect}" unless values[d].key?(setup[d].to_s) }
  folder = File.basename(File.dirname(file))
  expected = dims.map { |d| setup[d] }.join("-")
  errors << "#{file}: folder is #{folder}, expected #{expected}" unless folder == expected

  sources = (s["sources"] || []).map { |x| x["path"] }
  sources.each { |p| errors << "#{file}: source #{p} is not a folder" unless File.directory?(p) }

  (s["blueprints"] || []).each do |b|
    path = b["path"].to_s
    errors << "#{file}: #{path} has no blueprint.yaml" unless File.file?("#{path}/blueprint.yaml")
    errors << "#{file}: #{path} is not directly under one of the sources" unless sources.include?(File.dirname(path))
    errors << "#{file}: id #{b["id"]} is not the id of #{path}" unless ids[b["id"]] == path
  end
  sources.each do |p|
    Dir.glob("#{p}/*/blueprint.yaml").each do |bp|
      dir = File.dirname(bp)
      errors << "#{file}: #{dir} is under a source and not listed in blueprints" unless (s["blueprints"] || []).any? { |b| b["path"] == dir }
    end
  end

  seen = {}
  text = ""
  %w[runbook missions].each do |list|
    (s[list] || []).each do |f|
      unless File.file?(f)
        errors << "#{file}: #{f} does not exist"
        next
      end
      body = File.read(f)
      front = body[/\A---\n(.*?)\n---\n/m, 1]
      meta = begin
        front ? YAML.safe_load(front) : {}
      rescue Psych::SyntaxError => e
        errors << "#{f}: front matter is not valid YAML (#{e.message[/line \d+ column \d+/]})"
        {}
      end
      %w[id title].each { |k| errors << "#{f}: no #{k} in the front matter" unless meta[k] }
      errors << "#{file}: #{list} id #{meta["id"]} is listed twice" if meta["id"] && seen[meta["id"]]
      seen[meta["id"]] = true
      key = list == "runbook" ? File.basename(f, ".md") : f.split("/")[1]
      errors << "#{file}: #{f} is not a variant for this setup" unless key_matches?(key, setup, values)
      text << body if list == "runbook"
    end
  end
  sources.each { |p| errors << "#{file}: no runbook task names the source #{p}" unless text.include?(p) }
end

if errors.empty?
  puts "check: #{setups.size} setup(s), #{ids.size} Blueprint(s), all found"
else
  puts errors
  exit 1
end
