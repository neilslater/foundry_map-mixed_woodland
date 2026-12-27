# Mixed woodland for FoundryMap

This companion gem supplies a temperate forest pack and three example maps
for [FoundryMap](https://github.com/neilslater/foundry_maps). It provides
absolute paths to the files. The generator, rendering and Foundry VTT export
live in the core gem.

## Use the pack

Install Ruby 3.3 or later, a C++17 compiler and make, and ImageMagick 7
with PNG, WebP and pkg-config. On macOS, install Xcode Command Line Tools
and run `brew install imagemagick pkg-config`.

The 0.2.0 gems are in preparation. Before publication, use both development
branches in your application's Gemfile and run `bundle install`.

```ruby
gem 'foundry_map', github: 'neilslater/foundry_maps', branch: 'woodland-companion-releases'
gem 'foundry_map-mixed_woodland', github: 'neilslater/foundry_map-mixed_woodland', branch: 'woodland-companion-releases'
```

Once published, pin the tested pair with `gem 'foundry_map', '0.2.0'` and
`gem 'foundry_map-mixed_woodland', '0.2.0'`. Keep your application lockfile.
The companion requires core 0.2.0 or later and loads it automatically.
Test upgrades before adopting them because the interfaces are experimental.

```ruby
require 'foundry_map'
require 'foundry_map-mixed_woodland'

pack = FoundryMap::Packs::MixedWoodland
inputs = { biome: pack.manifest, config: pack.example('junction') }
identity = FoundryMap::MixedWoodland.validate(**inputs)
puts identity.fetch('sha256')
generator = FoundryMap::MixedWoodland.new(**inputs)
```

If migrating from a local trial, move `.manifest` and `.example` from
`FoundryMap::MixedWoodland` to `FoundryMap::Packs::MixedWoodland`.
Use the returned paths for the CLI's `--biome` and `--config` options.
Core also accepts custom compatible packs. Validation checks all resources
and returns the biome identity without rendering. If a pair is unsupported,
check the reported format and algorithm, then restore a tested gem pair.

Choose `junction` for three approaches, `bend` for a turn, or `forest` for
unbroken woodland. Both manifests share 26 prepared variants. The default
manifest includes the difficulty marker. Use `manifest(markers: false)` and
omit both difficulty image arguments to keep terrain data without a visible tile.

See the [woodland guide](https://github.com/neilslater/foundry_maps/blob/e51340573e170390bcaa901fbfcd16985d9101be/examples/mixed-woodland.md)
for CLI and Ruby use and Foundry import instructions. Retain both gem
versions, the biome digest, configuration, seed and rendering stack for replay.

## Development

The development bundle pins the core candidate by commit until 0.2.0
is published. The packaged gem depends only on the minimum core version.

```sh
bin/setup
bundle exec rake
```

The default task runs RSpec with 95% minimum line and branch coverage,
RuboCop and its exception audit, YARD documentation checks, an updated
dependency audit and package inspection. The specs check the examples,
compare both manifests and verify the SHA-256 checksums of the artwork,
masks and wall files. Integration specs use core to validate all six
manifest and example combinations and check both require orders. Run `bundle exec rake spec` for the specs alone or
`bundle exec rake package_check` to build and inspect the gem in `pkg/`.

CI runs on pushes to main, pull requests and a monthly schedule. It tests
Ruby 3.3, 3.4 and 4.0 on macOS with the minimum core and runs quality
checks once on Ruby 4.0. After the Git pin is removed, CI also resolves
the latest released core and verifies the loaded version before testing.
The shared `ncs_rubocop_conf` v0.2.1 policy supplies the base, Rake and
RSpec profiles. Discuss any lint exceptions with the maintainer and record
each approved exception with an immediately preceding `# RuboCop rationale:`.

See the [changelog](CHANGELOG.md) for pack revisions.

## Credits and licence

The [licence notice](LICENSE.txt) assigns terms by file type.

| Files | Terms |
| --- | --- |
| Code, documentation and **all JSON**, including biome manifests, Foundry wall data and example configurations | [MIT](LICENSE.txt) |
| **PNG images only**, including textures, trees, rocks, undergrowth, the difficulty marker and all masks | [CC0 1.0 Universal](CC0-1.0.txt) |

The two identifiers in the gem metadata describe different parts of the
package. When redistributing the gem or a substantial portion of its
MIT-covered files, include the copyright and permission notice in
`LICENSE.txt`. You can reuse the PNGs separately without attribution
under CC0.

### Sharing generated maps

The supplied artwork needs no attribution when sharing rendered WebPs.
Check the terms of any other assets you add. Foundry Scenes include
transformed wall data and generation metadata includes the normalised
configuration. We recommend distributing `LICENSE.txt` alongside Scenes
with pack walls or metadata based on the included examples.

### Artwork provenance

The [marked](assets/mixed-woodland/biome.json) and
[unmarked](assets/mixed-woodland/unmarked.json) manifests record
a credit for each material image and object variant, plus a SHA-256
checksum for each file it uses. The source history below covers the
`mixed-woodland-1` and `mixed-woodland-1-unmarked` revisions.

#### Ground, path and marker

- **Forest floor** — Neil Slater generated the source artwork in Midjourney
  and finished the seamless 2400 × 2400 px `forest-floor-02.png` in GIMP.
- **Difficulty marker** — Neil Slater made the white D in GIMP. Only the
  marked manifest uses the transparent 100 × 100 px `difficult-01.png`.
- **Path** — `forest-path-049a.png` is adapted from
  [Ground 049 A by ambientCG](https://ambientcg.com/view?id=Ground049A)
  under [CC0 1.0](https://docs.ambientcg.com/license/).

The path source was `Ground049A_1K-JPG_Color.jpg` (SHA-256
`5d2afdae5a5a5657f838ee685caad7bb8877d3545df2213cb90060b99e6fa94e`).
The path uses a 480 × 480 px Lanczos resize with the 8-bit sRGB channels
scaled from 0–255 to 0–80 red, 0–85 green and 0–91 blue. The tile repeats
five times along each axis to make the 2400 × 2400 px PNG.

#### Trees, rocks and undergrowth

Neil Slater used the image generator in Codex to create 24 illustrations
for FoundryMap, using his own textures and earlier illustrations as style
references. Two enlarged oaks bring the total to 26 variants. The project
retains the prompts separately. The gem includes the prepared transparent
PNGs at 100 px per five-foot square.

| Manifest type | Variant numbers | Source and preparation |
| --- | --- | --- |
| `large-deciduous` | 01–04 | Four oak crowns. Oak 01 guided the other three. |
| `large-deciduous-xl` | 01, 03 | Lanczos enlargements of large oaks 01 and 03 from 700 × 700 to 980 × 980 px. |
| `small-deciduous` | 01–02 | Large oak 01 guided small oak 01, which guided 02. |
| `large-rock` | 01–04 | A preview of an oak and shrub guided rock 01. Rocks 02–04 used rock 01 as their reference. |
| `low-shrub` | 01–06 | Six dogwoods. The first used oak 01 as a reference. The first two guided 03–06. |
| `fern` | 01–05 | Dogwood 01 guided ferns 01 and 02. Fern 03 reverses the sweep of 02. Clusters 04 and 05 draw on both originals. |
| `bramble` | 05–07 | Three round patches based on earlier bramble studies. Study 02 supplied the leaf reference. |

#### Masks and walls

FoundryMap preparation scripts produced the placement, foliage and difficulty
masks and Foundry v12 wall coordinates for these variants. They used geometric
discs for trees and fern roots, artwork silhouettes for rocks and brambles,
and fitted polygons for dogwoods. The manifests link each variant to its
supporting files, including the masks and walls shared by oaks of one size.
