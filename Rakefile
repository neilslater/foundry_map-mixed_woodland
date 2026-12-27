# frozen_string_literal: true

require 'rubygems/package'
require 'rspec/core/rake_task'

RSpec::Core::RakeTask.new(:spec)

require 'rubocop/rake_task'

RuboCop::RakeTask.new

desc 'Reject unapproved RuboCop exceptions and malformed rationale comments'
task :rubocop_audit do
  sh 'bundle exec ncs-rubocop-conf-audit'
end

require 'yard'

YARD::Rake::YardocTask.new

desc 'Fail when Ruby API objects lack YARD documentation'
task :yard_check do
  YARD::Registry.clear
  YARD.parse('lib/**/*.rb')
  documented_types = %i[class module method constant]
  undocumented = YARD::Registry.all.select do |object|
    public_object = object.type != :method || object.visibility == :public
    documented = !object.docstring.empty? || !object.tags.empty?
    documented_types.include?(object.type) && public_object && !documented
  end
  abort "Undocumented API:\n#{undocumented.map(&:path).sort.join("\n")}" unless undocumented.empty?
end

desc 'Check bundled gems for known vulnerabilities'
task :audit do
  sh 'bundle exec bundle-audit check --update'
end

GEMSPEC = 'foundry_map-mixed_woodland.gemspec'
GEM_PATH = File.join('pkg', Gem::Specification.load(GEMSPEC).file_name)

desc 'Build the companion gem in pkg/'
task :build do
  mkdir_p 'pkg'
  sh 'gem', 'build', GEMSPEC, '--output', GEM_PATH
end

desc 'Check the built archive against the tracked pack and public files'
task package_check: :build do
  package = Gem::Package.new(GEM_PATH)
  assets = IO.popen(%w[git ls-files -z -- assets], &:read).split("\0")
  expected = assets + %w[CHANGELOG.md README.md LICENSE.txt CC0-1.0.txt lib/foundry_map-mixed_woodland.rb
                         examples/bend.json examples/forest.json examples/junction.json]
  files = package.contents
  abort "Missing files: #{expected - files}\nUnexpected files: #{files - expected}" unless files.sort == expected.sort
  abort 'Unexpected gem licences' unless package.spec.licenses.sort == %w[CC0-1.0 MIT]
  core = Gem::Dependency.new('foundry_map', '>= 0.2.0')
  abort 'Expected only foundry_map >= 0.2.0 at runtime' unless package.spec.runtime_dependencies == [core]
  abort 'Unexpected push host' unless package.spec.metadata['allowed_push_host'] == 'https://localhost.invalid'
end

desc 'Run non-spec quality checks'
task quality: %i[rubocop rubocop_audit yard_check audit package_check]

desc 'Run the complete local quality suite'
task default: %i[spec quality]
