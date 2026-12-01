# Unreal 5.8 Mesh Terrain (Mesh Partition) in Whispers 5.8

Project: `D:/Unreal Projects/Whispers 5.8`. Engine: `D:/Program Files/Epic Games/UE_5.8`. Read the project
`AGENTS.md` and `docs/agents/ue-mcp-toolchain.md` first: one editor writer, preserve unrelated changes, no blind
restarts.

## Driving the editor

- **Bridge:** `python tools/unreal_mcp.py --python-file <file> --timeout N` runs editor Python through the native
  MCP on port 8000, which starts automatically with the editor.
- **Auto-save:** the bridge saves dirty packages before each call. Keep each call's change complete.
- **Python globals:** they persist between calls. Keep actor references inside functions, and clear globals and
  collect garbage before running a commandlet.
- **Python modules:** keep them in `Content/Python/<Package>/`, call them with `importlib.reload`, and read results
  from the JSON `output` / `error_message`.
- **Git Bash paths:** Git Bash rewrites `/Game/...` arguments into Windows paths. Run commandlets from PowerShell.

## Heightmap import

- **Tool:** the engine tool is Modeling Mode › Mesh Partition › Mesh Partition Heightmap Import, which drives
  `FHeightmapImporter`. Its rules:
  - It takes a 16-bit grayscale PNG.
  - World Z = value / 65535 × Size Z, with the mesh base at Z 0.
  - The mesh is centred on world (0, 0), and image rows run along +Y, so north (the image top) is −Y.
  - Each vertex samples pixel centres bilinearly.
  - It has no origin control. Encode real elevations (Size Z bigger than the highest point) and never move the
    terrain afterwards: section actors keep stale World Partition descriptors when they are moved.
- **Python:** `unreal.WhispersMeshTerrainImportLibrary.import_heightmap_to_current_editor_world(...)` wraps the same
  importer.
  - Pass Epic's `/MeshPartition/DataAssets/MPD_Default.MPD_Default`, origin 0, and save-and-unload False.
  - It reports "found 0 section descriptors" because the sections are not saved yet. The import has still happened;
    `save_current_level()` saves it.
- **Shading:** the raw import has nearly zero tangents. Fix them with
  `rebuild_mesh_partition_provider_shading_in_current_editor_world`, which leaves heights unchanged.
- **Size:** the grid is quads × sections. A 4096 m map at 2048 quads (2 m vertices, 8.4 million triangles) worked
  well. Sections are blocks of 256–512 m.
- **Verify:** line-trace known points after reopening. Traces return None for a few seconds after load, so retry.

## Compile and HLOD (editor closed)

- **Order:** close the editor through the bridge (`quit_editor` when nothing is dirty). Then run
  `UnrealEditor-Cmd.exe <uproject> <map> -run=WorldPartitionBuilderCommandlet -AllowCommandletRendering -SCCProvider=None -unattended -ini:EditorPerProjectUserSettings:[/Script/ModelContextProtocolEngine.ModelContextProtocolSettings]:bAutoStartServer=False -abslog=<log>`
  with one of these:
  - `-Builder=WorldPartitionMeshPartitionBuilder -ReuseMode=ByModifierHash`. This compiles the sections and removes
    stale ones. After a definition or material change use `-ReuseMode=ForceRebuild`: the modifier hashes are
    unchanged, so the old sections (with the old material) would be reused.
  - `-Builder=WorldPartitionHLODsBuilder`. This builds the HLODs and must run after the compile.
- **Memory:** the Mesh Partition builder needed about 48 GB of commit for 8.4 million triangles. It runs out of
  memory with the editor and ComfyUI (the owner's, about 30 GB; never close it) both open.
- **No HLOD on small maps (2 km or less).** A merged HLOD layer re-bakes the whole terrain material, about 160 MB per
  cell and 30–40 min, on every change, and a killed build leaves cells baked from the wrong material. The owner refused
  the wait. Instead load the whole map:
  - game: set the main runtime grid's `LoadingRange` to 3 km. It is on
    `<WorldPartition>.WorldPartitionRuntimeHashSet_0.RuntimePartitionLHGrid_0` (`unreal.find_object`); Python reaches
    these unexposed classes only by C++ property names (`LoadingRange`, `RuntimePartitions`);
  - editor: a `LocationVolume` over the map, then `load()`. Without a loaded region the editor draws only HLOD, and
    with neither the terrain is invisible;
  - remove the HLOD actors and clear `default_hlod_layer`. Then a terrain change is only the section build (2 min) and
    a material change needs no build at all.
  Script: `e2k_level.whole_map_loaded()` and `always_loaded()`.
- **Ray-tracing memory:** hardware ray tracing uses each Nanite section's fallback mesh. At the engine default (20% of
  the triangles) the whole-map terrain was 800 MB of ray-tracing geometry against a 400 MB budget (the on-screen
  warning trips at 20% of it), and editor Play counts the editor's preview copy as well. Use project copies of
  `TP_DefaultHighEndPlatformRenderData` at 2% and `TP_DefaultPreviewSection` at 5%
  (`NaniteFallbackPercentTriangles`, set through the transformer's `export_text`/`import_text`), then a
  `ForceRebuild` section build. Result on E2K: 12 MB always resident, 29 MB at most; editor traces still within 1–14 cm.
  Measure with `csvprofile frames=120` in Play (`RayTracingGeometry/*SizeMB` columns; run `csvprofile stop` if Play
  ends first).

## Shaping with modifiers (roads, pads)

- **Setup:** use an Actor with a `SplineComponent` and a `SplineModifier`, both added through `SubobjectDataSubsystem`.
  Then call `bp_set_spline_component(spline)`.
- **Settings:** `write_mode` is a bit mask: 1 positions, 2 weight channels, 3 both. `plateau_distance` = half
  the road width, `falloff_distance` = the blend, and `use_spline_scale_for_falloff` False. Spline points carry the
  road's Z.
- **Binding:** bind with `bp_set_affected_mega_mesh(mesh_partition)`. `bp_bind_to_nearest_mesh_partition()` left the
  modifier unbound, with no effect and no warning. A bound modifier shows up as "N ToRemove" in
  `MeshPartition.ReportSectionStatus`.
- **Spline tangents (root cause of "angles"):** `add_spline_point` + `set_spline_point_type(CURVE_CLAMPED)` from
  Python leaves every tangent at ZERO, so the spline is a polyline with a corner at each point (it looked like
  28-37 m bends). Always set tangents explicitly (`set_tangents_at_spline_point`, arrive = leave), and write points
  evenly spaced (10 m): Unreal's interpolation assumes even spacing. `road_beside_river.py` exports points and
  tangents from a smoothing cubic and checks the Hermite curve Unreal will draw (>= 40 m, ends included).
  Measure bends on the real spline at 1 m over 4 m spans; 10 m sampling hid the corners.
- **Road curves:** a grid route smoothed by a Gaussian keeps visible angles. Ease the bends locally to a minimum
  radius (40 m) with an elastic band that pushes points back out of the clearances each step; one global smoothing
  value either leaves the angles or cuts across the lake shore. Make the roadbed plateau at least half the ribbon
  width (5 m for a 9 m ribbon), or cut banks rise over the shoulders.
- **Joining a road to a pad:** profile the road after the pad exists, and pin it to the pad level from where it
  enters the pad, grade-capping the approach. A road profiled from natural ground ended 4.4 m above the E2K forecourt.
- **Label prefixes:** clean-up by label prefix must not match another family: deleting `E2K_Road_*` ribbon chunks also
  deleted `E2K_Road_Modifier` (and saved). Give generated actors a distinct prefix (`E2K_RoadSurface_`).
- **Finding them again:** modifier actors are spatially loaded and are unloaded after an editor restart. Load them
  (`WorldPartitionBlueprintLibrary.get_actor_descs()` by label, then `load_actors(guids)`) before a by-label
  create-or-update, or it makes duplicates.
- **Checking it:** editor traces hit the compiled sections, so they show the old ground until the Mesh Partition
  builder and the HLOD rebuild run. Verify after the rebuild.

## Terrain material and painting

- **Material:** a project-owned instance of the third-party master plus a project-owned copy of its definition (MPD),
  assigned with `mesh_partition.set_editor_property("mega_mesh_definition", mpd)`. Never edit the pack's own assets.
  The definition's `channel_map` names the paint channels the material samples (Sensei: `Material B`…`Material E`,
  `RemoveAutoMaterial`).
- **Painting:** spline modifiers paint channels: `weight_channels` takes `SplineModifierWeightEntry` items
  (`weight_channel_name` is a `ChannelName` struct: build it, then set its `name`; `value` 1; blend `MAX`), and the
  spline's own plateau and falloff are the alpha. A closed spline with `mesh_closed_interior` paints its whole
  interior; a weights-only modifier (`write_mode` 2) paints without moving ground, e.g. a band along a contour.
- **Channel texel size:** 25 cm (Sensei's) is wasted memory for bands that blend over metres; use 50 cm.
- **Sensei master:** `Use AO?` fails to compile (an empty texture object inside the pack, "Requires valid texture");
  leave it off. Material errors are logged when the instance saves, not on `update_material_instance`.
- **Checking it:** the viewport keeps showing the compiled sections' old material until the forced rebuild.

## Interactive road authoring (E2K, 18 October 2026)

- **Authority:** the in-editor spline is the source of truth. `e2k_shaping.apply()` only creates missing modifiers from
  JSON and re-applies settings; `reset_spline_from_json(label)` is the explicit reset; `export_splines()` snapshots.
- **Road look = terrain paint, not a mesh.** A second, weights-only `SplineModifier` on the road actor's one spline
  writes a `Road` channel with plateau 0 and falloff F. The engine falloff is linear per terrain vertex, so
  Road = 1 − d/F is a distance field and the material rebuilds asphalt, edge lines and noise-broken shoulders from
  d = (1 − Road)·F. It follows spline drags natively, and nothing floats or intersects. Road displacement is set to
  Sensei's neutral 0.5 so tessellation stays on everywhere else.
- **Channel samples** need the resource node wired to `ChannelTextureInput`; their output is a vector (use `.x`);
  `line` is an HLSL keyword. Compiled sections carry a per-section page table in Custom Primitive Data: a channel is
  packed only if the section mesh has non-zero weights for it.
- **Save the definition explicitly.** Struct edits to an MPD (`channel_map`, build variants) do not mark it dirty:
  `save_loaded_asset(d)` silently skipped it for hours (the Road channel and the ray-tracing pipelines never reached
  disk; the build then reported "Invalid channel, not found in the definition" and the road was missing in Play). Call
  `d.modify()` first and `save_loaded_asset(d, False)`, then check the file.
- **Selection pause:** `MegaMesh.Preview.PauseTransformerPipeline` (default on) pauses the Nanite static-mesh build of
  preview sections while a modifier is selected; the editor then draws and collides with the live dynamic preview
  mesh, which was within 3 cm of the spline 8 s after an edit (measured). Tessellation is not shown until deselect.
- **Play needs the section build:** `tools/e2k_build_for_play.ps1` (saves, closes the editor, builds, checks the
  report, reopens). `-ForceRebuild` after any definition or material-channel change.
- **Vegetation:** PCG with a Mesh Partition Query (Final, Channels `Road`) → Surface Sampler. The query builds its own
  surface from the modifier stack (no collision dependency) and reads the paint channel. Terrain-change events reach
  PCG only with `pcg.MegaMesh.EnableInteropEvents=1` ([SystemSettings], default 0); a partitioned volume then
  regenerates only the touched cells. Gotchas measured: the "Filter By Attribute" node in by-value mode passed every
  point (use "Attribute Filter"); `unreal.Rotator(a, b, c)` is roll, pitch, yaw (name them or trees fall over); a
  `generate()` in the same script that set the graph or cleaned it was ignored (call it separately); the query also
  samples the lakebed (filter `$Position.Z`).
- **Breaking up a spline row (HP01):**
  - **Rows:** sample densely (2.4 m), keep candidates near jittered "grove centres" (a second, sparser spline sample
    with random drops), thin at random, then self-prune with set bounds for a minimum gap.
  - **Spatial Noise is unreliable:** its Perlin2D acted as per-point randomness or as a constant at every transform
    scale tried, so it made no groves.
  - **Difference node:** in INFERRED mode its output is spatial data, and a following point node fails with "Attribute
    '$Density' was not found". Set mode DISCRETE.
  - **Ground cover round row points:** feed the points, with set bounds, into the Surface Sampler's "Bounding Shape" pin.
    The Mesh Partition Query is still the surface, so it lands on real ground. Then filter with a Distance node (CENTER
    shapes) for the ring.
- **Foliage render settings:** set these per spawner on the ISM descriptor, never on the pack's assets:
  - `world_position_offset_disable_distance`: stops the wind beyond it, which saves the velocity pass and shadow
    re-renders.
  - `shadow_cache_invalidation_behavior` RIGID: swaying plants keep their cached VSM pages.
  - `cast_shadow` off and `visible_in_ray_tracing` off for ground litter.

  Masked Nanite ferns are the costliest raster in a forest view; control them with density and cull distance.
- **Compiled paint channels are BC4** (TC_Alpha, 8 levels per 4x4 block); the editor preview is uncompressed, so
  sharp features drawn from a channel look right in the editor and stepped in Play. Position error is about block
  size / 20 (5 cm at 25 cm texels) whatever the ramp slope. Draw thin features (edge lines) from a dedicated steep
  ramp channel (`RoadEdge`, 2 m) rather than the wide 7 m field, and give them worn, ragged edges. Never change the
  compiled channel textures' compression: TC_Grayscale scrambled every channel in Play (a rebuild restores them).
- **Low fallbacks need Nanite ray tracing:** with a 2% fallback, Lumen hardware ray tracing hit the coarse fallback
  instead of the drawn terrain and painted soft dark patches (not shadow maps: they survived VSM off, mist and fog
  off; gone with Lumen GI off). Set `r.RayTracing.Nanite.Mode=1` so ray tracing uses the real Nanite geometry.
- **Not a double draw:** each compiled section has `MeshComponent_0` (the Nanite terrain) and
  `VirtualTextureFallbackMeshComponent_0` (same mesh, "visible"). The engine creates the second one with main pass,
  depth pass, ray tracing and shadows off (MeshPartitionCompiledSection.cpp); it only draws into a Runtime Virtual
  Texture, and E2K has none. Measured in Play at a fixed view: 557 vs 554 draw calls and 384,879 vs 384,869
  primitives with it present vs hidden, GPU 7.6 vs 7.7 ms. Leave it alone. `FarFieldMeshComponent` is hidden in game.
- **Reloading a level from Python** (`load_level` on the open map) crashed the editor with "World Memory Leaks";
  reopen the editor instead.

## Water, sky and Play

- **Lake:** a `WaterBodyLake` plus a `WaterZone`. The spline is wound counter-clockwise (+X toward +Y, positive
  signed area). After editing points, re-set `spline_curves` to fire the rebuild.
  - Set `affects_landscape` to False and disable any `LakeModifier`.
  - Calm waves: a `GerstnerWaterWaves` with a `GerstnerWaterWaveGeneratorSimple` (6 waves, 60–400 cm wavelength,
    0.4–3 cm amplitude), applied with `set_water_waves`.
  - Make the lake and zone always loaded.
- **Sky:** Ultra Dynamic Sky is `/Game/UltraDynamicSky/Blueprints/Ultra_Dynamic_Sky`.
  - Yaw −90 points its north at world −Y.
  - Set by display name: `Time of Day`, `Sun Light Intensity` (75000), `Apply Exposure Settings`,
    `Cloud Coverage`, `Fog`.
  - It rebuilds its components when a variable changes (old ones become `TRASH_…`), so re-read them. The `Sun`
    component needs Allow MegaLights off; check the class loads before removing other lights.
- **Play capture:**
  1. Turn off background throttling (`unreal.PerformanceService`).
  2. Call `editor_request_begin_play`.
  3. Restore the minimised editor window (`ShowWindow(handle, 9)`).
  4. Set the player controller's control rotation per view, then call the MCP tool `capture_image` with
     `{"source": "game"}`.
  5. End Play and restore throttling.
