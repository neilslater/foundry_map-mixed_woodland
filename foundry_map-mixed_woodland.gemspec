# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = 'foundry_map-mixed_woodland'
  spec.version = '0.2.0'
  spec.summary = 'Woodland artwork and encounter configurations for FoundryMap.'
  spec.description = <<~DESCRIPTION
    Generate a forest junction, a bend in a trail or unbroken woodland with FoundryMap.
    The pack supplies terrain textures, trees, rocks, undergrowth, masks and wall data.
    The PNG images are CC0 1.0. Code, documentation and all JSON files are MIT-licensed.
  DESCRIPTION
  spec.authors = ['Neil Slater']
  spec.homepage = 'https://github.com/neilslater/foundry_map-mixed_woodland'
  spec.required_ruby_version = '>= 3.3.0'
  spec.licenses = %w[MIT CC0-1.0]
  spec.metadata['allowed_push_host'] = 'https://localhost.invalid'
  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['bug_tracker_uri'] = "#{spec.homepage}/issues"

  spec.add_dependency 'foundry_map', '>= 0.2.0'

  spec.files = Dir['lib/**/*.rb', 'assets/**/*.{png,json}', 'examples/*.json'] +
               %w[README.md CHANGELOG.md LICENSE.txt CC0-1.0.txt]
end
