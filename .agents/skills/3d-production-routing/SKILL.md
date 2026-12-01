---
name: 3d-production-routing
description: Choose a practical workflow for 3D concepts, generated meshes, material maps, procedural Three.js reconstruction and game animation.
---

# Route 3D production

Start with the intended deliverable: image reference, editable geometry,
textured mesh, material maps, rigged character or engine-ready animation.
Inspect the supplied assets and the target engine before selecting a route.

For a game asset, check first whether the owner's Fab library (including Quixel
Megascans) already has one. Use the VibeUE `fab` skill and `unreal.FabService` in
the Whispers 5.8 editor; the AGENTS.md "Asset sourcing" rule applies.

| Need | Skill |
| --- | --- |
| Find or import an owned Fab / Quixel Megascans asset | VibeUE `fab` (`unreal.FabService`) |
| Explore silhouettes or edit an accepted image | `image-reference-workflow` |
| Front sheet, parts and modeling references | `character-sheet-pipeline` |
| Generate images, meshes, material maps or video through fal.ai | `fal-ai-generation` |
| Work through an existing Higgsfield account | `higgsfield-workflow` |
| Editable procedural geometry in Three.js | `img2threejs` |
| Model or revise hard-surface props, furnishings or architecture in Blender | `blender-hard-surface-modeling` |
| Validate and deliver a PBR material | `materials-to-game` |
| Analyze motion timing | `motion-reference-workflow` or `video-watch` |
| Rig, skin, animate and export in Blender | `blender-game-animation` |

Read the selected skill before execution. Its presence does not mean its MCP,
CLI, account or editor is connected. Inspect live capabilities and exact model
schemas; keep provider choices and accepted references from the current task.

For a game asset, separate concept acceptance from mesh acceptance. Verify
topology, scale, materials, rig, root motion and engine import as applicable.
A successful API request or attractive render is not an engine handoff.
Record the chosen route and acceptance criteria in the current project card.
