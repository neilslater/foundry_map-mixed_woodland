# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = 'foundry_map-mixed_woodland'
  spec.version = '0.1.0'
  spec.summary = 'Prepared mixed woodland artwork, masks and example maps for FoundryMap.'
  spec.authors = ['Neil Slater']
  spec.required_ruby_version = '>= 3.3.0'
  spec.license = 'Nonstandard'
  spec.metadata['allowed_push_host'] = 'https://localhost.invalid'
  spec.files = Dir['lib/**/*.rb', 'assets/**/*.{png,json}', 'examples/*.json', 'README.md']
end
