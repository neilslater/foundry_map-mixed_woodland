# frozen_string_literal: true

module FoundryMap
  # Local resources supplied by the optional woodland asset gem.
  class MixedWoodland
    # Absolute location of the prepared pack, independent of the working directory.
    def self.manifest(markers: true)
      file = markers ? 'biome.json' : 'unmarked.json'
      File.expand_path("../assets/temperate-forest-trial/#{file}", __dir__)
    end

    # Return a checked example map configuration path.
    def self.example(name = 'junction')
      raise ArgumentError, 'expected junction, forest or bend' unless %w[junction forest bend].include?(name)

      File.expand_path("../examples/#{name}.json", __dir__)
    end
  end
end
