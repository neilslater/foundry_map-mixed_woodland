# Changelog

## 0.2.0 (unreleased)

- Generate a woodland junction, a bend in a trail or an unbroken forest
  with the three example configurations. The README walks through making
  a map in Ruby and importing it into Foundry VTT v12.
- Rename the default example Scene to `Woodland Junction`. The junction
  keeps its seed, layout, background, walls and difficulty markers.
- Require `foundry_map >= 0.2.0`. Loading the companion also loads the
  generator. Move `.manifest` and `.example` calls from
  `FoundryMap::MixedWoodland` to `FoundryMap::Packs::MixedWoodland`.
- Move the pack to `assets/mixed-woodland` and use the matching ID,
  `foundry-map/woodland-biome@1` format and `mixed-woodland@1` algorithm.
  Both revisions retain the trial 6 resource bytes, order and calibration.
  Validate each manifest with all three configurations through core.
- License the code, documentation and all JSON files under MIT. Dedicate
  the PNG images, including masks, to the public domain under CC0 1.0.
  Include both texts and the file-by-file scope in the gem.
- Replace the path texture with a CC0 adaptation of ambientCG Ground 049 A
  in `trial-6-woodland` and `trial-6-woodland-unmarked`. Path appearance and
  manifest digests change. The trail geometry and terrain rules are unchanged.
- Add development setup, continuous integration and package integrity checks.

### Canonical biome identities

The public headers change the manifest digests. The trial 6 entries refer
to the final local build before migration, after the texture replacement.

| Gem | Manifest revision | SHA-256 from core |
| --- | --- | --- |
| 0.2.0 | `mixed-woodland-1` | `741f7670beb8bffa7076515729e61f85206c67148612f211ac31d691652d08b6` |
| 0.2.0 | `mixed-woodland-1-unmarked` | `43b262c4e1e78d450bdc9f2b5aee2a32a4c900b7c10eea679334a2623828e8d9` |
| 0.1.0 local | `trial-6-woodland` | `67f2386a5fe8d5ca8574530f5bf4f21697d3b368a56bb2eeea4a787901c957cc` |
| 0.1.0 local | `trial-6-woodland-unmarked` | `69bed539b38b487a3c1266921706affcf35e2d2fdc0dacf17abc2be5e4b47dec` |

## 0.1.0 (local build)

- Supply the `trial-5-woodland` and `trial-5-woodland-unmarked` manifests,
  26 shared variants and three example configurations for FoundryMap.
- Provide paths to the manifests and examples without loading the generator.
