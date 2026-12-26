# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = 'foundry_map-mixed_woodland'
  spec.version = '0.2.0'
  spec.summary = 'Prepared mixed woodland artwork, masks and example maps for FoundryMap.'
  spec.description = <<~DESCRIPTION
    #{spec.summary} The MIT licence covers the code, documentation and all JSON files.
    The PNG images, including masks, are dedicated to the public domain under CC0 1.0.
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
