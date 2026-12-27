# Mixed woodland for FoundryMap

Make a three-way junction, a bend in a trail or a stretch of unbroken
forest. This pack supplies the trees, rocks, undergrowth and terrain,
along with the shapes that define walls and difficult ground.
[FoundryMap](https://github.com/neilslater/foundry_maps) turns them into
a battlemap and a Scene for **Foundry VTT v12**.

<img src="https://raw.githubusercontent.com/neilslater/foundry_map-mixed_woodland/86c3b8f6205b4837b576a65845d36b5054ce7085/docs/images/bend.webp" width="500" alt="A single path bends from the upper left through dense trees and boulders towards the right edge of the map">

*Bend, seed 42. [Make this map](#make-another-map) with the second example.*

The first Ruby example creates **Woodland Junction** on a 40 × 40 grid
of five-foot squares. Prefer the command line?
Use the [FoundryMap CLI walkthrough](https://github.com/neilslater/foundry_maps/blob/c17a42925ebb08dcfb35416accc6d6bd4ce81c8c/README.md#generate-your-first-map).

## Installation

You need **Ruby 3.3 or later**, Bundler, Git, a C++17 compiler, Make,
`pkg-config` and ImageMagick 7 with PNG and WebP support. You can make
and view the map on your computer without running Foundry.

On macOS, install the Xcode Command Line Tools with `xcode-select --install`
if needed. With [Homebrew](https://brew.sh/) available, run the following
in Terminal. Check that `ruby -v` reports at least 3.3.

```sh
brew install imagemagick pkg-config
ruby -v
bundle -v
```

If `bundle` is missing, run `gem install bundler` with that Ruby active.

**Version 0.2.0 is in preparation.** In a directory where you keep your
projects, run this block once. It creates `woodland-demo`, writes a Gemfile
and installs both gems from GitHub. No repository checkout is needed.

```sh
mkdir woodland-demo && cd woodland-demo && cat > Gemfile <<'RUBY'
source "https://rubygems.org"

gem "foundry_map", github: "neilslater/foundry_maps",
                   ref: "6d934e4031ee72c7fd6a7b93fa71e713c353c6e0"
gem "foundry_map-mixed_woodland", github: "neilslater/foundry_map-mixed_woodland",
                                  ref: "1e22f98238aad4918257e02ad2303f827c28d114"
RUBY
bundle install
```

Keep `Gemfile.lock` so you can install the same versions again.

## Generate your first map

Save the following as `junction.rb` in `woodland-demo`. The configuration
sets the seed and the three paths. The manifest tells FoundryMap which
artwork to use and where it can be placed.

```ruby
require "fileutils"
require "foundry_map"
require "foundry_map-mixed_woodland"

pack = FoundryMap::Packs::MixedWoodland
woods = FoundryMap::MixedWoodland.new(
  config: pack.example("junction"),
  biome: pack.manifest
)

FileUtils.mkdir_p("out")
woods.generate(
  image: "out/woodland.webp",
  background_src: "woodland/woodland.webp",
  difficulty_image: "out/difficulty.webp",
  difficulty_src: "woodland/difficulty.webp",
  scene: "out/scene.json",
  metadata: "out/generation.json"
)
```

Run the script from the directory containing your Gemfile.

```sh
bundle exec ruby junction.rb
```

You should find four files in `out/`, including a 4000 × 4000 pixel
background. The two `_src` values are the paths Foundry will use after
you copy the images.

## Import into Foundry VTT v12

Open `out/woodland.webp` to see the map. The grid and walls appear in
Foundry. A separate tile shows white **D** markers on difficult ground.

| File in `out/` | What to do with it |
| --- | --- |
| `woodland.webp` | Copy the background to `Data/woodland/woodland.webp`. |
| `difficulty.webp` | Copy the transparent overlay to `Data/woodland/difficulty.webp`. |
| `scene.json` | Import this file into a new blank Scene. |
| `generation.json` | Keep this record of the seed, settings and placements for replay. |

1. In your Foundry user data directory, create `Data/woodland/` and
   copy both images there. The Scene uses paths relative to `Data`, so
   match the filenames and capitalisation.
2. **Import replaces the selected Scene's data.** Create a new blank Scene,
   right-click it in the Scenes directory, choose **Import Data** and
   select `out/scene.json`.
3. Open **Woodland Junction**. Check the grid and walls, then try hiding
   the difficulty tile. The markers are a visual aid. The GM still applies
   movement costs.

## Make another map

| Configuration | Path layout | Starting seed |
| --- | --- | --- |
| [junction](examples/junction.json) | Three paths meet in a clearing | 1 |
| [bend](examples/bend.json) | One trail turns through the woods | 42 |
| [forest](examples/forest.json) | Woodland with no trail | 42 |

Try the bend without markers. Save the following as `bend.rb` and run
`bundle exec ruby bend.rb`. This keeps the first map intact. With
`markers: false`, omit both difficulty arguments. The metadata still
records difficult terrain.

```ruby
require "fileutils"
require "foundry_map"
require "foundry_map-mixed_woodland"

pack = FoundryMap::Packs::MixedWoodland
woods = FoundryMap::MixedWoodland.new(
  config: pack.example("bend"),
  biome: pack.manifest(markers: false)
)

FileUtils.mkdir_p("bend")
woods.generate(
  image: "bend/woodland.webp",
  background_src: "bend/woodland.webp",
  scene: "bend/scene.json",
  metadata: "bend/generation.json"
)
```

To try a different seed, copy a configuration into your project.

```sh
pack=$(bundle info foundry_map-mixed_woodland --path)
cp "$pack/examples/junction.json" my-woods.json
```

Change `"seed": 1` to `"seed": 17` in `my-woods.json`. In a copy of
`junction.rb` set `config: "my-woods.json"` and choose new output and
Foundry folders. Existing output files are protected by default.

See the [woodland guide](https://github.com/neilslater/foundry_maps/blob/c17a42925ebb08dcfb35416accc6d6bd4ce81c8c/examples/mixed-woodland.md) for
[troubleshooting](https://github.com/neilslater/foundry_maps/blob/c17a42925ebb08dcfb35416accc6d6bd4ce81c8c/examples/mixed-woodland.md#troubleshooting), custom encounters and
replay. If the native build fails on macOS, check `xcrun --find clang++`
and `pkg-config --modversion MagickCore`. If a Scene is missing images,
check the two `_src` paths against the folder names under `Data`.

## Versions and compatibility

When both gems are on RubyGems, keep the `source` line and replace the
two GitHub entries with `gem "foundry_map", "0.2.0"` and
`gem "foundry_map-mixed_woodland", "0.2.0"`. Run `bundle install` again.

This pack loads `foundry_map` 0.2.0 or later. The API is experimental.
Keep both gem versions, the seed, the configuration and `generation.json`
to reproduce a map on the same graphics stack.

If you're upgrading from the trial, move calls to `.example` and `.manifest`
from `FoundryMap::MixedWoodland` to `FoundryMap::Packs::MixedWoodland`.
To check a pack without generating a map, use
`FoundryMap::MixedWoodland.validate(biome: pack.manifest)`. This checks
every resource and returns the pack identity and file checksums.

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
