# frozen_string_literal: true

RSpec.describe FoundryMap::Packs::MixedWoodland do
  describe '.example' do
    it 'defaults to the Woodland Junction encounter', :aggregate_failures do
      expect(described_class.example).to eq(described_class.example('junction'))
      expect(JSON.load_file(described_class.example).fetch('scene_name')).to eq('Woodland Junction')
    end

    { 'junction' => 3, 'bend' => 2, 'forest' => 0 }.each do |name, count|
      it "loads the #{name} configuration", :aggregate_failures do
        path = described_class.example(name)
        expect(path).to eq(File.expand_path("../../../examples/#{name}.json", __dir__))
        config = JSON.load_file(path)
        expect(config.fetch('format')).to eq('foundry-map/mixed-woodland-config@1')
        expect(config.fetch('branches').size).to eq(count)
      end
    end

    it 'rejects unknown names and paths' do
      expect { described_class.example('../junction') }.to raise_error(ArgumentError, /junction, forest or bend/)
    end
  end

  describe '.manifest' do
    let(:marked) { JSON.load_file(described_class.manifest) }
    let(:unmarked) { JSON.load_file(described_class.manifest(markers: false)) }
    let(:directory) { File.expand_path('../../../assets/mixed-woodland', __dir__) }

    it 'defaults to the marked biome' do
      expect(described_class.manifest).to eq(File.join(directory, 'biome.json'))
    end

    it 'identifies the public woodland format and algorithm' do
      expect(marked).to include('id' => 'mixed-woodland', 'format' => 'foundry-map/woodland-biome@1',
                                'algorithm' => 'mixed-woodland@1')
    end

    it 'shares all content except the revision and difficulty overlay', :aggregate_failures do
      expect(marked.fetch('revision')).to eq('mixed-woodland-1')
      expect(unmarked.fetch('revision')).to eq('mixed-woodland-1-unmarked')
      expect(marked.fetch('materials').delete('difficulty_overlay')).to include('image')
      expect(unmarked.except('revision')).to eq(marked.except('revision'))
    end

    it 'credits the source of the path texture', :aggregate_failures do
      path = marked.fetch('materials').fetch('path')
      expect(path.fetch('image').fetch('path')).to eq('materials/path/forest-path-049a.png')
      expect(path.fetch('provenance')).to include('https://ambientcg.com/view?id=Ground049A', 'CC0 1.0')
    end

    it 'includes all prepared variants' do
      variants = marked.fetch('object_types').flat_map { |type| type.fetch('variants') }
      expect(variants.size).to eq(26)
    end

    it 'references exactly the bundled artwork, masks and wall files' do
      files = Dir.glob('{materials,objects}/**/*.{json,png}', base: directory)
      expect(resources(marked).map { |item| item.fetch('path') }.uniq).to match_array(files)
    end

    it 'matches the recorded SHA-256 for every resource', :aggregate_failures do
      resources(marked).uniq.each do |resource|
        path = resource.fetch('path')
        expect(Digest::SHA256.file(File.join(directory, path)).hexdigest).to eq(resource.fetch('sha256')), path
      end
    end

    def resources(value)
      case value
      when Hash
        return [value] if value['path'].is_a?(String)

        resources(value.values)
      when Array then value.flat_map { |item| resources(item) }
      else []
      end
    end
  end
end
