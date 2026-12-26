# frozen_string_literal: true

require 'foundry_map'

# Map generation and companion resources for Foundry VTT.
module FoundryMap
  # Each companion owns a separate module of resource paths.
  module Packs
    # Prepared woodland assets and example encounters.
    module MixedWoodland
      # Absolute location of the prepared pack, independent of the working directory.
      #
      # @param markers [Boolean] include the visible difficult terrain overlay
      # @return [String] path to the biome manifest
      def self.manifest(markers: true)
        file = markers ? 'biome.json' : 'unmarked.json'
        File.expand_path("../assets/mixed-woodland/#{file}", __dir__)
      end

      # Return a checked example map configuration path.
      #
      # @param name [String] one of junction, forest or bend
      # @return [String] absolute path to the JSON configuration
      # @raise [ArgumentError] if the example name is unknown
      def self.example(name = 'junction')
        raise ArgumentError, 'expected junction, forest or bend' unless %w[junction forest bend].include?(name)

        File.expand_path("../examples/#{name}.json", __dir__)
      end
    end
  end
end
