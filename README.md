# Mixed woodland for FoundryMap

Local asset gem for Neil Slater's FoundryMap experiment. See the provenance
credits in the manifests. No redistribution licence is specified.

Build with `gem build foundry_map-mixed_woodland.gemspec`. The gem supplies
paths to local files and has no generator dependency. Install the core
`foundry_map` gem separately to generate maps.

```ruby
require 'foundry_map-mixed_woodland'
puts FoundryMap::MixedWoodland.manifest
puts FoundryMap::MixedWoodland.example('junction')
```

Choose junction, bend or forest. Use `manifest(markers: false)` and omit both
difficulty arguments to retain mechanical data without a visible marker tile.
Both manifests share one copy of 26 prepared variants. The default one is
the approved trial-5-woodland manifest. Build output belongs under pkg/.
