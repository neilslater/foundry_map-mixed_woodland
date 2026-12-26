# frozen_string_literal: true

require 'simplecov'

SimpleCov.start do
  enable_coverage :branch
  primary_coverage :branch
  minimum_coverage line: 95, branch: 95
  skip '/spec/'
end

require 'foundry_map-mixed_woodland'
require 'digest'
require 'json'

RSpec.configure do |config|
  config.example_status_persistence_file_path = '.rspec_status'
  config.disable_monkey_patching!
  config.expect_with :rspec do |expectations|
    expectations.syntax = :expect
  end
end
