# Mixed woodland for FoundryMap

This companion gem supplies a temperate forest pack and three example maps
for [FoundryMap](https://github.com/neilslater/foundry_maps). It provides
absolute paths to the files. The generator, rendering and Foundry VTT export
live in the core gem.

## Use the pack

The companion requires Ruby 3.3 or newer and has no runtime dependencies.
To install from a checkout, run the following from the repository root.

```sh
mkdir -p pkg
gem build foundry_map-mixed_woodland.gemspec --output pkg/foundry_map-mixed_woodland-0.1.0.gem
gem install --local pkg/foundry_map-mixed_woodland-0.1.0.gem
```

```ruby
require 'foundry_map-mixed_woodland'

woodland = FoundryMap::MixedWoodland
puts woodland.manifest
puts woodland.example('junction')
```

Choose `junction` for three approaches, `bend` for a turn, or `forest` for
unbroken woodland. Both manifests share 26 prepared variants. The default
manifest includes the difficulty marker. Use `manifest(markers: false)` and
omit both difficulty image arguments to keep terrain data without a visible tile.

To generate a map, install `foundry_map` separately and require it alongside
this gem. See the [woodland guide](https://github.com/neilslater/foundry_maps/blob/main/examples/mixed-woodland.md)
for a complete Ruby example and Foundry import instructions.

## Development

```sh
bin/setup
bundle exec rake
```

The default task runs RSpec with 95% minimum line and branch coverage,
RuboCop and its exception audit, YARD documentation checks, an updated
dependency audit and package inspection. The specs check the examples,
compare both manifests and verify the SHA-256 checksums of the artwork,
masks and wall files. Run `bundle exec rake spec` for the specs alone or
`bundle exec rake package_check` to build and inspect the gem in `pkg/`.

CI runs on pushes to main, pull requests and a monthly schedule. It tests
Ruby 3.3, 3.4 and 4.0 on macOS and runs quality checks once on Ruby 4.0.
The shared `ncs_rubocop_conf` v0.2.1 policy supplies the base, Rake and
RSpec profiles. Discuss any lint exceptions with the maintainer and record
each approved exception with an immediately preceding `# RuboCop rationale:`.

See the [changelog](CHANGELOG.md) for pack revisions.

## Credits and licence

The [manifest](assets/temperate-forest-trial/biome.json) credits Neil Slater
and identifies AI-generated artwork. No redistribution licence is specified.
