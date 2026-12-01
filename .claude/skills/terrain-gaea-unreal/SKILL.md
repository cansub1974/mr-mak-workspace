---
name: terrain-gaea-unreal
description: Build a game terrain in Gaea 2 and bring it into Unreal 5.8 Mesh Terrain (Mesh Partition) with water, sky, compiled sections and HLOD. Use for any new or replacement terrain, heightmap, lake, river or valley landscape.
---

# Terrain: Gaea 2 → Unreal 5.8 Mesh Terrain

The owner judges terrain by eye, from the ground and from the water. Every rule below comes from a terrain the
owner rejected. Read [lessons](references/lessons.md) once before the first build.

## Principles

- **Natural geography.** Gaea's own nodes make every landform: mountains, ridges, valleys, erosion, rivers and
  shores. A layout guide may only say *where* (a basin here, a valley there). It is a very soft, low-frequency
  height bias, blurred over at least 150 m, and it never defines slopes, banks, benches, pads or roads.
- **The owner shapes the build areas in Unreal.** Pick sites that are already gentle and report what they would
  need. The terrain carries no carving, pads, terraces, roads or "restore" masks.
- **Eye-level truth.** A terrain is done only after inspecting it in perspective, at eye level and from the water,
  on every shoreline and around every build site. Top-down hillshades hide walls, streaks and cut-outs.
- **Performance.** Size the mesh to the job, stream it in blocks, and give distant blocks an HLOD.

## Steps

1. **Brief.** Write down size, layout (what goes where), water levels and build sites, quoting the owner. Ask
   only about what is missing. *Done:* every feature has a position and the owner's words beside it.
2. **Gaea graph.** Build the landforms with Gaea nodes, write the `.terrain` and build with Swarm
   ([Gaea CLI](references/gaea-cli.md)). Iterate at 1K, then build the final at full resolution. *Done:* a 16-bit
   heightmap whose range fits its height scale, with nothing clipped.
3. **Inspect offline.** Render perspective views with a water plane (Blender or the preview script): from the
   water toward every shore, from each build site, and one high oblique per quadrant. Look for walls, parallel
   streaks, terracing, pits below the water level, spikes and flat plateaus. *Done:* every view looked at and
   every defect fixed in the graph, not patched afterwards.
4. **Measure build sites.** For each road or building site, report natural slope, grade, cross-slope and the
   cut/fill that flattening would need. *Done:* numbers in hand for each site. If a site is steep, change the
   layout guide or pick another site; never sculpt it.
5. **Unreal import.** Use a new World Partition level and the engine importer, with heights encoded as real
   elevations so nothing moves afterwards ([Unreal mesh terrain](references/unreal-mesh-terrain.md)). *Done:*
   traced heights at the known points match the heightmap after the level is reopened.
6. **Water, sky, compile, HLOD.** Add water bodies, Ultra Dynamic Sky and a PlayerStart. Compile the Mesh
   Partition sections, then build the HLODs. *Done:* `MeshPartition.ReportSectionStatus` shows everything up to
   date, and the HLOD log shows every actor built with a component.
7. **Inspect in Play.** Stand at each build site and on the water and capture several directions. Check the
   distant hills (no cut-outs), shorelines, water edges and exposure. *Done:* screenshots reviewed by you before
   anything is shown to the owner.
8. **Report and record.** Publish to the Workspace tab and add new lessons to
   [lessons](references/lessons.md). *Done:* the lessons file says what this build taught.
