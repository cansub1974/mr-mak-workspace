# Lessons from rejected terrains (Hotel Eden, October 2026)

Each lesson names the defect the owner saw, then the rule that prevents it.

## Landform

- **Owner: "what the actual fuck is that?" (T02).** Roads and hotel grounds were carved into a trench and a pit.
  Rule: terrain carries natural ground only; the owner shapes road and building sites in Unreal with mesh tools.
- **Owner: "dogshit" (T03).** Distance-to-shore formulas made the landforms: uniform cones, a continuous 14 m bank
  along the shore that read as a dam, and benches. Rule: Gaea nodes make landforms. A layout guide is a blurred
  height bias only.
- **Curtain streaks.** A hand-drawn diagram's pixel stair-steps became creases running up every slope that was
  derived from a distance field, and erosion deepened them into vertical stripes. Rule: never derive slopes from
  distance transforms of drawn masks. If a drawn mask must be used, blur it at least 8 m before thresholding, and
  only use it to place things.
- **Restore masks.** Blending the designed ground back over eroded ground made ledges and fading rills at the
  blend edge. Rule: erosion runs everywhere. Fix water-level problems in the layout, not with masks.
- **"Rocky shoreline" means a natural steep, irregular shore** with varied height and coves. It does not mean a
  uniform bank, and it does not mean modelled boulders: the owner places rocks later.
- **Map-edge rims** added extra height right up to the water, making 60 m walls where the lake left the map. Rule:
  keep water inside the map, enclosed by natural hills, so nothing has a map-edge seam and no view leaks out.
- **Measured from the reference:** Hotel Eden's ground floor is about 19 m above the water (the lake façade,
  72.6 m wide, spans 1,240 px of the reference image), with the façade about 60 m from the water. That is a site
  target to look for in natural ground, not to sculpt.

## Gaea landforms that work (E2K, 18 October 2026)

- **Mountains and the layout bias.** Use MountainRange, then Autolevel (its raw output is compressed, median about
  0.13), then Combine Multiply by a "soften" map (smaller foothills where build sites go), then Combine Subtract of a
  broad "lower here" map with Clamp None, then Autolevel, then one Erosion2 over everything, then Thermal2.
  Clamping the subtraction at 0 makes a flat floor with a crease.
- **Closed basins.** Erosion2 fills a closed basin with sediment. Every duration tried raised the basin 30–70 m, and
  the discharge settings don't prevent it. Let Gaea leave its flat sediment floor, put the water level just above
  that floor (so the shore is where Gaea's slopes meet it), and give the lake depth with a soft lowering after
  erosion, under the water only.
- **Eroding separately.** Eroding the mountains first and then adding them to the guide leaves the guide's own
  shapes visible: smooth trenches, a bowl and a too-dominant guide.
- **Build sites need a raised, flat-topped bench in the bias** (about 0.7 of the bowl's depth), or the lake swallows
  it, plus softened mountains there. Measure the site; don't sculpt it.
- **Read the drainage.** Erosion2's Flow output shows where rivers really go; route rivers, swamps and roads along
  it.
- **Thermal2 needs all its ports** (In, Out, AreaMask, SedimentRemoval, Wear, Deposits), or it fails with "Index was
  outside the bounds".
- **Blender inspection renders:** run `blender -b --factory-startup` (the owner's add-ons error in the background)
  and set the heightmap image to Non-Color. sRGB decoding sinks the land under the water plane.

## Process

- **Defects reported as done.** Top-down hillshades looked fine while the shore was a striped wall at eye level.
  Rule: eye-level and from-the-water views of every shore and build site before reporting.
- **Over-reaching.** Gentle requests ("tab", "export") were met with extra unrequested work, and the core ask was
  missed. Rule: deliver exactly the brief, then offer extras in one line.
- **Delete and replace carefully.** Destroy only the actors you identified, and let the Mesh Partition builder
  remove stale compiled sections (its log reports how many it removed).

## Unreal specifics that cost hours

- **Compiled sections:** the cooked or played terrain is the compiled sections, not the editor preview. Run
  `WorldPartitionMeshPartitionBuilder` after every terrain change.
- **HLOD:** with no HLOD, distant blocks unload in Play and hills cut out. Use a MESH_MERGE layer that is not
  spatially loaded as the level's default HLOD layer. The template's Instanced layer fails on compiled-section
  materials ("missing usage flag InstancedStaticMeshes") and its merged parent comes out empty.
- **Ultra Dynamic Sky:** the editor viewport does not apply its exposure. Judge exposure in Play.
- **Stale shadows:** sky-coloured slivers after an import, or jagged dark ground shapes in Play, are stale virtual
  shadow map cache pages, not holes or HLOD. Diagnose in Play with `r.Shadow.Virtual.Cache 0` (they vanish) and
  `wp.Runtime.HLOD 0` (they stay). Fix: one flush at startup. Use an always-loaded actor whose BeginPlay runs
  `r.Shadow.Virtual.Cache 0`, waits 1 s, then runs `r.Shadow.Virtual.Cache 1` (see `e2k_level.shadow_refresh()`). Prove holes with traces before chasing them.
- **Spawn checks:** read the pawn's location over the first 20-30 s of Play before reporting a spawn problem. One
  capture run is not evidence.
