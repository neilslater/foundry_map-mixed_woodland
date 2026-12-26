# frozen_string_literal: true

require 'open3'
require 'tmpdir'

RSpec.describe FoundryMap::Packs::MixedWoodland do
  # These are the canonical manifest identities returned by the public reader.
  {
    true => '741f7670beb8bffa7076515729e61f85206c67148612f211ac31d691652d08b6',
    false => '43b262c4e1e78d450bdc9f2b5aee2a32a4c900b7c10eea679334a2623828e8d9'
  }.each do |markers, digest|
    %w[junction bend forest].each do |name|
      it "validates #{name} with markers=#{markers} through core", :aggregate_failures do
        biome = described_class.manifest(markers:)
        identity = FoundryMap::MixedWoodland.validate(biome:, config: described_class.example(name))
        expect(identity).to include('id' => 'mixed-woodland', 'algorithm' => 'mixed-woodland@1', 'sha256' => digest)
        expect(identity.fetch('resources').size).to eq(markers ? 81 : 80)
      end
    end
  end

  it 'rejects an example used as a manifest' do
    expect { FoundryMap::MixedWoodland.validate(biome: described_class.example) }
      .to raise_error(ArgumentError, /junction.json/)
  end

  it 'rejects a manifest used as a configuration' do
    biome = described_class.manifest
    expect { FoundryMap::MixedWoodland.validate(biome:, config: biome) }.to raise_error(ArgumentError, /biome.json/)
  end

  def unsupported_pack(dir)
    file = File.join(dir, 'unsupported.json')
    manifest = JSON.load_file(described_class.manifest)
    File.write(file, JSON.generate(manifest.merge('algorithm' => 'unsupported@2')))
    file
  end

  it 'explains an incompatible pack before attempting to load artwork' do
    Dir.mktmpdir do |dir|
      expect { FoundryMap::MixedWoodland.validate(biome: unsupported_pack(dir)) }
        .to raise_error(ArgumentError, /unsupported@2.*mixed-woodland@1/)
    end
  end

  [%w[foundry_map-mixed_woodland], %w[foundry_map foundry_map-mixed_woodland],
   %w[foundry_map-mixed_woodland foundry_map]].each do |libraries|
    it "keeps distinct pack and generator APIs when loading #{libraries.join(' then ')}" do
      output, status = Open3.capture2e(RbConfig.ruby, '-e', load_check, *libraries)
      expect(status).to be_success, output
    end
  end

  def load_check
    <<~RUBY_CHECK
      module FoundryMap
        module Packs
          module Other
            def self.manifest = 'other.json'
          end
        end
      end
      ARGV.each { |name| require name }
      abort 'missing validator' unless FoundryMap::MixedWoodland.respond_to?(:validate)
      abort 'helper leaked' if %i[example manifest].any? { |name| FoundryMap::MixedWoodland.respond_to?(name) }
      abort 'missing pack' unless File.file?(FoundryMap::Packs::MixedWoodland.manifest)
      abort 'other pack changed' unless FoundryMap::Packs::Other.manifest == 'other.json'
    RUBY_CHECK
  end
end
