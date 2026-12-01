# Executive Corridor EC01 · 11 November 2026 (in review)

The owner asked for the Level 3 Executive Corridor (outside Meredith's office and bedroom) after `Level3Corridor.png`,
modelled in the hotel model at game quality. Read `knowledge/hotel-eden-executive-corridor-ec01.md`.
- **Built and saved in MS02** (`EC01 | Executive corridor`). The previous master is backed up as
  `master_MS02/backups/Hotel_Eden_Master_MS02_pre-EC01_2026-11-11.blend`.
- **Contents:**
  - mahogany and figured-veneer panelling with fluted pilasters, the dado, the entablature and the cornice;
  - carved double doors (office, bedroom) with carving from CC0 scans, and a six-panel side door;
  - 18 AIC portraits in AF02 frames;
  - 12 S06 brass oil-lamp sconces with WallSconce game-rule spots;
  - the emerald runner and plank floor, a plain warm ceiling, and 25 UCX colliders.
- **Checks pass on reopen.** All original objects are unchanged; the 78 placeholders are preserved and excluded; no
  clashes; no missing images.
- **Tab:** `executive-corridor-ec01-review.html`, on the Hotel Eden card.
- **Waiting on the owner:** the look review, the runner brightness, the portrait sizes, the lamp brightness, and
  whether to port to Unreal. Unreal still needs the zone tag in `DefaultGameplayTags.ini` and a confirmed circuit.
- **Still pending from before:** SH01 work in MS02. SH01 is already built in its own working file and Unreal (see
  `knowledge/hotel-eden-staff-hallways-sh01.md`); check with the owner before touching it.

# Standalone launch PK11 · 20 October 2026 (working)

The owner asked for a standalone game launch to measure real frame times. Read `knowledge/hotel-eden-standalone-pk11.md`.
- **Play:** double-click `tools/standalone/Launch-EdenE2K.cmd` in Whispers 5.8. `-View <name> -Profile` starts at one of
  12 named views and profiles 1,800 frames into `results.json`.
- **Build:** `D:/AI_Modelling/hotel_eden/builds/PK11/package` (4.1 GB), from `hotel-build-pk11/build.ps1`. The cook takes
  about 4 minutes.
- **First numbers (ForestRoad, 1080p, TSR at 73%):** 113.5 fps median; frame 8.8 ms, GPU 6.6 ms, render thread 8.8 ms.
  The render thread is the bound. The biggest GPU pass is MegaLights at 1.26 ms. The editor was loading at the same time.
- **The cook fix:** the cook asserted (FAnisotropyPS) because the Substrate legacy-conversion node in three Megascans
  masters had its Anisotropy pin wired, while no layer sets anisotropy. The pin was unplugged headlessly; the look doesn't
  change. Fuzzy shading was never the cause.
- **Fuzzy shading:** restored on the 32 moss instances, at the owner's request. The build was rebuilt with it on.
  The fix needed `recompile_material` after the headless edit, because the StateId has to change.
- **RT01 ray tracing overflow (fixed):** the 20 Megaplants poplars and the gate bush rank (Greasewood A, about 19.9 M
  vertices) are out of ray tracing. The texture pool is now 3000 MB. Each is a skinned Nanite
  assembly of 82–125 M vertices, which never fit the stream-out buffer. After the rebuild there was no overflow at
  GroveWest or GateStraight. See `knowledge/hotel-eden-entrance-en01.md`.
- **The launcher checks focus before typing:** on 20 Oct its SendKeys landed in the owner's terminal.
- **EN03: grounds vegetation removed at the owner's request.** The poplars, bushes and maples are gone, and the lane
  and gate stay. It gained 0.3–0.8 ms.
- **LC01 + LM01 (21 Oct): the lobby ceiling now lights fully, and the hotel's lights follow the player.** Hidden on
  floors the player isn't on. From outside, only the lobby and 15 lit guest rooms are on. It needed two Director C++
  fixes and is frame-time neutral (MegaLights already culls out-of-view lights). See `hotel-lights-lm01/README.md` and
  `knowledge/hotel-eden-lighting-lm01.md`.
- **GL01 (21 Oct): motion blur off, and the hotel glass fixed, at the owner's request.** Motion blur needs
  `r.MotionBlur.Amount=0`, because Ultra Dynamic Weather resets the quality cvar to 5 at BeginPlay. The glass costs about
  0.35 ms. The glass is now Thin
  Translucent with Lumen front-layer reflections. It is no longer the milky volumetric sheet. See
  `hotel-glass-gl01/README.md` and `review-media/hotel-glass-gl01/GL01_glass_before_after.png`.
- **In the open editor:** never sweep properties across materials, because that broke its Python interpreter on 20 Oct.
  Targeted MaterialEditingLibrary edits are fine: GL01 rebuilt the glass master that way on 21 Oct. Headless
  (`UnrealEditor-Cmd -run=pythonscript`) is still the safe route with the editor closed.

# Front entrance EN01 · 20 October 2026

The owner asked to finish the front entrance from the FG02 gate (reference + fountain sketch in D:/Downloads). Built in
L_EdenE2K by `Content/Python/WhispersEdenE2K/e2k_entrance.py`:
- **Lane:** kerbed 2K cobble lane, 4.48 x 52.6 m, 2,124 tris, no Nanite. It stops 19.5 m before the facade; the end kerb
  is a separate mesh, to delete for the fountain plaza.
- **PCG** (`PCG_E2K_Entrance`): 20 Black Poplars and Greasewood bushes at the gate walls and kerbs.
- **Grove (EN02, the owner rejected the first pass):** dense big Norway Maples (35 Field, 49 Forest_01-03), with no
  understory (removed for performance at the owner's request) and no wind. They grow only inside the closed kidney spline `EN01_GroveOutline` round the north
  end, framing the gate. Nothing grows beside or south of the hotel, and there are no saplings.
- **Inputs:** editable splines and keep-out volumes in `Hotel Eden/EN01 Entrance`.
- **Config:** `r.Nanite.MaxVisibleAssemblyParts=524288` (Megaplants).
- **Checks (Play):** gates open and close; the lane reads stone footsteps.
- **Tab:** `front-entrance-en01-review.html`.
- **Read:** `knowledge/hotel-eden-entrance-en01.md`.
- **Checkpoint:** `D:/AI_Modelling/hotel_eden/checkpoints/E2K_before_entrance_EN01_20261020`.
- **Found, not fixed:** since MM01, the hotel floor MIs return DefaultPhysicalMaterial in Play (footsteps sound
  outdoors). Awaiting the owner.
- **Waiting on:**
  - the owner's look review and the fountain/garden decision;
  - the absolute frame time. The first pass's A/B said about 0.1–0.2 ms GPU; the denser EN02 grove is unmeasured.

# Hotel collision fix after MM01 · 20 October 2026

The owner: "Half the rooms I cannot enter because of a collider." Root cause: the MM01 mesh pass put the bump-into meshes
on a 5% Nanite fallback, and the fallback is the complex collision mesh; the two merged interior wall sections lost their
door openings (32 of 80 doorways blocked by an invisible collider, `Door_Traces.json`). Fixed in the live editor with one
rule (`hotel-memory-mm01/mm01_rules.py`: walkables and shell-like pieces 100%, other bump-into pieces 25% ≥ 500 triangles):
401 meshes rebuilt, 0 of 80 doorways blocked, footstep-survey sweeps and Play spot checks recorded. Hotel fallback
triangles 0.73 → 1.76 M (before MM01 9.46 M); the memory numbers are in the review tab.
- **Tab:** `hotel-memory-mm01-review.html` (Collision and Nanite, numbers table).
- **Read:** `knowledge/hotel-eden-memory-mm01.md` (lessons incl. the collision checks to run after any collision change).
- **Waiting on:** the owner's walk-through (rooms, stairs, staff wing).

# Hotel memory: executed · MM01 · 20 October 2026

The owner said "do all of it", remove the staff clothing, re-bake if useful. Done in Whispers 5.8 and the MS02 master:
clothing removed (levels, assets, master saved in place 3.35 → 2.67 GB); texture tiers applied with MaxTextureSize
(hotel textures ≈1,482 → ≈615 MiB at full mips, 4K 70 → 5); 189 one-off materials → 2 masters (`MM01/M_HE_Master_PBR`,
`M_HE_Master_Glass`) + 128 instances + 16 kept; 1,882 ornament/overhead meshes without collision, Nanite fallbacks 100% → 5%
(25% on walkable pieces). Editor resident in L_EdenE2K 31.2 → 28.4 GB; mesh data 685 → 188 MB, collision 573 → 120 MB,
nav collision 894 → 166 MB, vertex buffers 694 → 295 MB. 18 fixed before/after cameras match.
- **Tab:** `hotel-memory-mm01-review.html` (numbers, comparison sheets, play checks).
- **Read:** `knowledge/hotel-eden-memory-mm01.md` (lessons) and `hotel-memory-mm01/README.md` (scripts). Future imports end
  with `hotel-memory-mm01/mm01_pipeline.py`.
- **Checkpoint:** `D:/Unreal Projects/Whispers 5.8/Saved/MCP/HotelMM01/Checkpoint/` (both maps + HotelEden folder, before).
- **Waiting on:** the owner's walk-through (doors, stairs, staff wing) after the collision change.

# Hotel memory: audit and consolidation plan · MM01 · 19 October 2026

The owner asked why the hotel uses so much memory in Unreal and for a plan to consolidate materials with like models.
Both audits ran with the editor and Blender closed (nothing changed). The hotel level loads 2,970 meshes, 265 textures
(about 1,482 MiB at full mips, 70 of them 4K = 70%), 189 unique Materials (58 untextured, 22 exact duplicates), 605 MiB
of mesh data and 470 MiB of full-triangle collision. Biggest single cluster: the staff-wing coats and shoes, 462 MiB,
including a 4K UV checker on `SH01 shoes | SneakersA`. The plan (tab "Memory - MM01 plan") takes textures to about
647 MiB (−56%) and 189 materials to about 6 masters + instances in five stages, with the collision and Nanite fallback
levers listed as optional.
- **Waiting on:** owner decisions (texture caps on approved assets, relief pages, clothing) and editor time for stage 0.
- **Read:** `hotel-memory-mm01-plan.md`; scripts and lessons in `hotel-memory-mm01/README.md`; receipts in
  `review-media/hotel-memory-mm01/`.

# L_Eden: ambience zones lowered 1.99 m · 19 October 2026

L_Eden's six `Amb_` zones were moved down 1.99 m, the fix E2K already had. The Level 1 / Upper split is now 614.22 m,
0.59 m under the Level 2 floor, so a player on Level 2 hears only the upper loop. Saved and confirmed on reopening.

# E2K: road straight to the hotel, lake view cleared · RG01 · 19 October 2026

The road now ends straight on the hotel's centre line, heading south to the north (entrance) side, at the gate point
(39.65, -245.17) on the forecourt's north edge. To get there it climbs past the forecourt's north-west corner and
turns back in a hairpin, in a cutting up to 11.7 m deep (the ground north of the forecourt is steep). The lake view
south of the hotel has no PCG plants (`E2K_LakeViewClear`, resizable) for hand placing. Built and checked in Play.
- **Next (owner):** the gate and the cobblestone drive to the entrance; hand-placed lake view.
- **Compass:** north = world -Y; the entrance faces north, the lake terrace south.
- **Tab:** `e2k-hotel-hp01-review.html` (RG01 section).

# E2K: hotel at the water, log and stump colliders · LS01 · 19 October 2026

The hotel moved 36 m toward the lake and the pad was extended 31 m on its lake side. The lake facade is now 17.6 m
(east end) to 27 m (centre) from the water, and the nearest water is 17.8 m from the hotel (was 54 m). A grass bank
runs down to the water. Logs and stumps have hidden box colliders (1,874; all 13 meshes checked in Play). The terrain
was rebuilt with the build-for-play script; spawn, lights and the sound zones all pass in Play.
- **Open:** (both closed in RG01).
- **Tab:** `e2k-hotel-hp01-review.html` (LS01 section).
- **Read:** the LS01 section of `knowledge/hotel-eden-terrain-e2k.md`.

# E2K: tree colliders, Lumen surface cache · LC01 · 19 October 2026

Every spruce in L_EdenE2K (hero giants, forest giants, mid canopy: 5,139) has an invisible box collider at its trunk
base. In Play, 100 of 100 sampled trees stopped the player at the bark, and the frame time is unchanged. The Lumen
"surface cache atlas oversubscribed" warning is fixed: `CardTexelDensityScale` 60 on Epic, in the project
`DefaultScalability.ini`, with no visible change. It takes effect on the next editor start (set by console this session).
UDS licence: owned (credits log OK). The E2K sound zones are correct (L_Eden's fixed later the same day).
- **Open:** forest between the hotel and the lake; (L_Eden zones and logs and stumps: done).
- **Tab:** `e2k-hotel-hp01-review.html` (LC01 section).
- **Read:** the LC01 section of `knowledge/hotel-eden-terrain-e2k.md`.

# E2K: hotel on the pad, hero groves, performance · HP01 · 19 October 2026

Hotel Eden (the `HotelEden` Level Instance) now sits on the L_EdenE2K pad, with its lighting (139 lights, GM checks pass)
and sound (exactly one zone per spot). The player starts in the lobby. The hero trees are now groves with clearings (199,
was a 355-tree colonnade), and ferns grow round every trunk (median 14). Performance pass: frame -0.6 to -1.0 ms at the
lobby, forecourt and lakeshore, unchanged in the forest, which now has more ferns.
- **Found:** L_Eden's ambience zones are 1.99 m too high (on Level 2 both loops play). Fixed in E2K, then in L_Eden.
- **Open:** forest between the hotel and the lake (collision: done in LC01).
- **Tab:** `e2k-hotel-hp01-review.html`.
- **Read:** the HP01 section of `knowledge/hotel-eden-terrain-e2k.md`.

# PK10 build · 16 October 2026

PK10 packages UDS01 (Ultra Dynamic Sky, exterior/interior exposure) and SD02 (door plates on the leaves, east corridor cleared).
`review-media/hotel-build-pk10/Whispers-Hotel-Eden-PK10-Windows.zip` (SHA-256 `53db8e6d…a7d5`). Build, CRC and startup PASS.
Owner to play it. The UDS licence tier needs checking before any public release.

# Door plates SD02 + east corridor cleared · 16 October 2026

The 14 staff door plates ("Staff only" gates, room numbers) are now merged into their leaves and swing with the door, in both hotel levels.
The grey block in the east corridor was #80's bare L6 test door kit. It is removed, and its lighting portal is an open
archway again. #80's door-drive test needs a real doorway if it is rerun. Read the SD02 section of
knowledge/hotel-eden-stairs-doors-footsteps-2026-10-16.md.

# L_Eden sky · Ultra Dynamic Sky UDS01 · 16 October 2026

Ultra Dynamic Sky replaces L_Eden's sun, sky light, atmosphere, clouds and fog. It runs a physical 75,000 lux sun at
10:00, with interior adjustments on. HotelEden_InteriorLook no longer clamps exposure; EX01's adaptation speeds are kept.
The hotel no longer glows from outside, and the patio sky is no longer dark. Owner to walk it in play. The UDS licence
tier needs checking before the next public build. Read knowledge/hotel-eden-sky-uds01-2026-10-16.md.

# Stairs, front/staff doors, footsteps · PK09 · 16 October 2026

Stairwells climb (SW01 ramps), the front entrance (FD01) and all 19 staff doors (SD01, one Blueprint) have the door
system, and the player has footsteps (FS01: wood, carpet, stone, outside). PK09 is the latest build. The owner still needs to
listen to the footsteps. Read knowledge/hotel-eden-stairs-doors-footsteps-2026-10-16.md.

# L_Eden builds PK07/PK08 · interior exposure EX01 · 16 October 2026

Whispers 5.8 now packages with L_Eden as GameDefaultMap. PK08 (latest) adds the hotel interior exposure (EV100
2.3–5.0). Eden_Sun lost its WhispersLight component (it zeroed the sun in play). Rebuild Mesh Partition sections
before cooking after terrain edits. Read knowledge/hotel-eden-build-pk07.md.

# All windows in stone · WS01 · 16 October 2026

Window brick (UR03 export lost face materials) fixed in the MS02 master and in Whispers 5.8 (54 window meshes
reimported). WP01: the 186 windows are now 9 prefabs + 18 fitted corner variants (27 meshes, walls unchanged),
in MS02 and Whispers 5.8. The lake-side "vertical beams" match Blender within 3 cm. Waiting on an owner screenshot. Read
`knowledge/hotel-eden-window-stone-ws01.md`.

# Passageways in Unreal · PF01 floors + PW01 walls · in L_Eden · 15 October 2026

The owner asked: "Please add the entire passageways (floors and walls) to the L_Eden level." Done in Whispers 5.8.

- **Where:** actors `PF01_PassagewayFloors` and `PW01_PassagewayWalls` in `L_HotelEden_Building`, which L_Eden
  instances as `HotelEden`, and in `L_HotelEden_OC02`. The Level 1 LF02 timber uses the PF01-trimmed mesh.
- **Checks:** all 791 placements in both levels after a reopen and in L_Eden's world, with 0.0 cm error and nothing
  detached. The receipt is `review-media/hotel-unreal-passageways/Unreal_Import_Checks.json`; the views are in
  `review-media/hotel-unreal-passageways/views/`.
- **Next:** passageway lighting. The Level 2 and 3 corridors are nearly black in the editor because no lights reach
  them.
- **Shared editor:** a Codex lighting session also uses this editor. Check `Saved/Logs/Whispers.log` before switching
  levels.
- **Scripts and lessons:** `hotel-unreal-passageways/README.md`.

# Passageway Walls · PW01 · built in the master · 14 October 2026

The owner asked for every passageway wall "in Eden's style", reusing models and textures, and "not like the staff
hallway". They chose a walnut wainscot at 1.45 m with muted-green patterned paper, a picture rail and an off-white
cornice. It is built in `D:/AI_Modelling/hotel_eden/working/master_MS02/Hotel_Eden_Master_MS02.blend`, which was saved
in place.

- **What was built:** collection `PW01 | Passageway walls`, on Levels 1–3 over the PF01 passageways.
  - 661 wainscot bays and 58 window aprons, as linked duplicates of 5 kit meshes.
  - 389 walnut posts.
  - 2,553 m² of wallpaper, 755 m of picture rail and 800 m of cornice.
- **Reused:** the bays are the lobby's own raised walnut bay, cut to 1.45 m. They keep the lobby atlas material, and
  the lobby's carved frieze is baked onto a flat face. Posts and rails use the I10 walnut; the cornice uses the LF06
  plaster colour.
  - The only new texture set is the wallpaper: Cooper Hewitt 1956-42-95, about 1890, CC0.
  - Kit: `D:/AI_Modelling/hotel_eden/working/furnishings_PW01/PW01_Wall_Kit.blend`.
- **Review tab:** `passageway-walls-pw01-review.html` ("Passageway Walls"): before/after, close views, reference beside
  built, what is reused, checks.
- **Checks:**
  - 0.03% of 382,840 coverage rays still see placeholder wall.
  - Clashes left are surface contact only.
  - The master diff against MS01 shows only PW01 plus the recorded PF01, LF02 and LW01 changes; all images are
    packed.
- **Unreal:** imported on 15 October 2026 (see the section above).
- **Waiting on:** the owner's look at the walls; then passageway lighting.
- **Before revising:** read `knowledge/hotel-eden-passageway-walls-pw01.md`. Re-run the scripts in
  `furnishings/passageway_walls_pw01/` in their listed order; each replaces only its own output.

# Passageway Flooring · PF01 · built in the master · 14 October 2026

The owner chose the B burgundy runner on the C straight oak at roughness **0.36**, oak in the lobby upper galleries
too, and then runners **only in hallways**. There are none in the Level 2 and 3 galleries or the Level 1 hall
outside the lake salon. It is built in the current master,
`D:/AI_Modelling/hotel_eden/working/master_MS02/Hotel_Eden_Master_MS02.blend`, which was saved in place.

- **What was built:** collection `PF01 | Passageway floors and runners`.
  - 1,376 m² of oak: L1 512, L2 484, L3 380.
  - 28 runners, 338 m, each with mitred rose-border end frames.
  - 54 saddles in the DR01 door walnut.
  - Level 1 replaces the trimmed LF02 placeholder flush. Levels 2 and 3 sit 4 mm on the host floor, which is
    unchanged.
- **Review tab:** `passageway-flooring-pf01-review.html` ("Built in the hotel"), with before/after renders,
  reference beside built, and fitted plans.
- **Checks:**
  - No placeholder visible on a 0.25 m ray grid.
  - No runner or saddle clashes.
  - The only changes from the saved master are PF01 and LF02.
- **Unreal:** imported on 15 October 2026 (see the passageways section at the top).
- **Waiting on:** the owner's look at the built passageways.
- **Before revising:** read `knowledge/hotel-eden-passageway-flooring-pf01.md`. Re-run the scripts in
  `furnishings/passageway_flooring_pf01/` in their listed order; each replaces only its own output.

# Lobby panelling in the desk walnut · LW01 · current master MS02 · 13 October 2026

The owner asked for the lobby wall panelling to use the reception desk's wood. The panelling has been changed in both
Unreal and Blender:
- **What changed:** 124 raised bays, 22 carved pillars and 22 fitted trims; the relief normals are kept.
- **Current master:** `D:/AI_Modelling/hotel_eden/working/master_MS02/Hotel_Eden_Master_MS02.blend`. MS01 is the
  previous master.
- **Records:** `D:/AI_Modelling/hotel_eden/working/lobby_wood_LW01/README.md` (scripts, restore, before/after views)
  and `knowledge/hotel-eden-lobby-wood-lw01.md`.
- **Stage 2:** the rest of the lobby woodwork followed: door trims, gallery joinery, fascias, rails, gothic posts,
  stair handrails and newels. The staff thresholds keep W02. MS02 was updated in place.
- **Not changed:** floor boards and soffits, hotel-wide doors, furniture.
- **Waiting on:** the owner's look.

# Hotel Eden master Blender model · MS01 · 13 October 2026

The owner asked for one master Blender file with everything done so far. It is
`D:/AI_Modelling/hotel_eden/working/master_MS01/Hotel_Eden_Master_MS01.blend` (3.3 GB, all images packed).
It contains the lobby (through OC02 and UR03), the SH01 staff wing and the approved DR01 doors.
It is a checked, unchanged copy of the DR01 working hotel; see that folder's `README.md`.
Use it as the starting point for future hotel revisions (copy into `working/<revision>`).

# Current staff library — fifteen approvals / F72 / BK04

Owner approved FUR-050 on 13 October 2026. [Approved bookcase](approved-media/staff-bookcase-bk04/bookcase/Bookcase_Game.blend) · [editable source](approved-media/staff-bookcase-bk04/bookcase/Bookcase_Editable_Source.blend) · [approval receipt](approved-media/staff-bookcase-bk04/Approval.json) · [F72 showroom](approved-media/staff-bookcase-bk04/approval-qa/Hotel_Eden_Furnishings_F72_Staff_Approved.blend) · [current review](staff-furniture-sq01-review.html#SQ12). BK04 freezes the exact separate SQ12 bookcase and flush rear wall-fit arrangement. Desk FUR-065 remains approved SQ03; meshes, UVs, PBR and pivots are unchanged. Use independent actors with the manifest anchors. Fifteen staff families approved; WP01 white finish variants await separate review. Actual Unreal integration pending. Read knowledge/hotel-eden-staff-furniture-sq12.md; do not rerun historical publishers or edit approved files in place.

# Historical SQ11 — MV04 and DT01 approval; superseded bookcase placement

FUR-104 / MV04 vanity and FUR-103 / DT01 drafting table are owner-approved and frozen as isolated sources/game masters in approved-media/staff-vanity-mv04 and approved-media/staff-drafting-dt01. Fourteen staff families approved. [Current bookcase review](staff-furniture-sq01-review.html#SQ11) · [current desk/bookcase assembly](review-media/staff-furniture-sq11/SQ11_Desk_Fit_Assembly.blend) · [F70 showroom](review-media/staff-furniture-sq11/Hotel_Eden_Furnishings_F70_SQ11.blend). The unchanged bookcase has moved 100mm forward on the desk; its mount is (0,+0.110,+0.774)m, scale 1. One-third rear overhang is a maximum allowance, not a required overhang; this position is fully supported. BK03 placement awaits review. Read knowledge/hotel-eden-staff-furniture-sq11.md. Actual Unreal integration pending; prior source/UV/PBR and approvals preserved.

# Current work: the hotel on the lake in L_Eden (EDEN03) · 13 October 2026

The full hotel (SH01 baseline plus the DR01 doors) is in **Whispers 5.8** `L_Eden`, as one Level Instance named
`HotelEden`. It is where the owner placed it, at (7,185.0, 3,972.5, 610) m, yaw 180°.

- **Grounds:**
  - a pad at 609.92 m;
  - three 8 m terraced steps at 604, 598 and 592 m;
  - a lakeside walk at 586.5 m, with the water 72 m from the façade.

  All of this is non-destructive Mesh Partition patch `HotelEden_Grounds_Patch`.
- **Water:** `Eden_MainLake` at 585 m with calm waves (`EdenCalmWaves`, 8.6 cm maximum).
- **Doors:** the door surrounds and one staff-wing mesh were detached components and are now attached, so everything
  follows the hotel when it is moved.
- **Scripts and receipts:** `hotel-unreal-eden/README.md` (EDEN03 section); views in
  `review-media/hotel-unreal-eden/views/eden03-*.png`.
- **Open with the owner:**
  - stone retaining walls and stairs on the terraces;
  - planting and shoreline rocks;
  - the water colour;
  - the islands (owner: later);
  - a PlayerStart.
- **Editor traps:**
  - The MCP `execute_python_code` tool saves all dirty packages before each call.
  - Python globals persist between calls.
  - Terrain edits may need `r.VT.Flush` before they draw.
  - Never use adaptive tessellation on a large patch.

# DR01 interior doors

The owner selected concept A take 2 for the standard interior single and double doors.
MK02_005 stays the approved exterior door. DR01 has been built and deployed in Blender on
27 Level 1 openings (32 leaves), in `D:/AI_Modelling/hotel_eden/working/doors_DR01/Hotel_Eden_DR01_Working.blend`.

- **Review tab:** `doors-dr01-review.html`.
- **Status:** approved on 12 Oct (A take 2, finish B polished dark walnut). Deployed in Blender on
  24 openings (29 leaves) with full, compact and slim frames. Bathrooms wait for a modest design.
- **Unreal:** installed on 13 Oct in Whispers 5.8 (copied `L_HotelEden_OC02`, then the L_Eden hotel instance).
  It passed with 100 placements and 29 movable leaves; 463 placements were retired.
- **Before revising:** read `knowledge/hotel-eden-doors-dr01.md`.
- **Pipeline:** rerun the scripts in `doors_DR01/source/` in background Blender. Do not bake
  in the live MCP session.

# Current correction — SQ10 / MV04 / F69

[Current vanity review](staff-furniture-sq01-review.html#SQ10) · [MV04 game Blender](review-media/staff-furniture-sq10/SQ10_Game.blend) · [F69 showroom](review-media/staff-furniture-sq10/Hotel_Eden_Furnishings_F69_SQ10.blend). The solid side wings now connect through a curved cradle around the mirror bottom. Five drawer fronts have inward-sloping borders into 4mm recessed panels. Low mirror/boxes and working ±12° pivots retained. MV03 is superseded / Changes requested; its files stay intact. BK02 shelf, DT01 drafting table, WP01 finishes and twelve approved originals unchanged. Read knowledge/hotel-eden-staff-furniture-sq10.md. Actual Unreal setup pending.

# Current correction — SQ09 / MV03 / F68

[Current vanity review](staff-furniture-sq01-review.html#SQ09) · [MV03 game Blender](review-media/staff-furniture-sq09/SQ09_Game.blend) · [F68 showroom](review-media/staff-furniture-sq09/Hotel_Eden_Furnishings_F68_SQ09.blend). Mirror lowered to 1.658m overall; raised box tops 0.900m. Separate solid supports and real side pivots; frame/glass tilt together ±12° on local X. MV02 is superseded / Changes requested. BK02 desk hutch remains SQ08; DT01, WP01 and twelve approved originals unchanged. Read knowledge/hotel-eden-staff-furniture-sq09.md. Actual Unreal setup pending.

# Current corrections — F67 / SQ08

MV02 vanity now has a true heart face, solid painted support panels and raised boxes in front. BK02 is a 1.08m desk-width hutch with shelves recessed 8mm, shown on the approved SQ03 writing desk. SQ07 MV01 and tall BK01 cases are superseded / Changes requested; preserve files as history. Drafting table and WP01 white variants are unchanged. Twelve original staff approvals remain frozen. Actual Unreal integration pending. Review the #SQ08 section in the stable staff tab.

# Current work — F66 / SQ07 and white WP01 finishes

Room5 drafting table DT01, Room4 makeup vanity MV01, Room8 wide/narrow bookcases BK01, and six white-painted variants of the approved bed/cabinet/wardrobe/desk/chair/chest are ready for review. Twelve previous staff approvals remain frozen. Use the stable staff review tab; review-media/staff-furniture-sq07 holds editable cages, reduced meshes, 2K Blender bakes, variant library and exports. F66 stages additions separately. Actual Unreal integration pending. Read knowledge/hotel-eden-staff-furniture-sq07.md before revising.

# Current update — telephone approved / F65

TP01 telephone appearance is owner-approved and frozen, bringing staff approvals to twelve families. Use approved-media/room-phone-tp01 and the F65 showroom. Geometry, UVs, textures and exports are unchanged. Keep ATTRIBUTION.md with released game credits. Actual Unreal integration, interaction and room placement remain pending. Do not rerun old TP01 or SQ06 publishers.

# Current update — SQ06 approved and TP01 imported

Both lamps and writing props are owner-approved and frozen. Eleven staff furnishings approved. The supplied telephone is imported into the Blender library with PBR maps and FBX/GLB exports; appearance and actual Unreal integration pending. F64 showroom stages phone in Development and approved SQ06 masters in Approved. See the existing staff review tab and knowledge/hotel-eden-room-phone-tp01.md. Do not rerun old SQ06 publishers or rebuild approved assets.

## SQ06 · Staff lamps and writing props · 11 October 2026

[Current review](staff-furniture-sq01-review.html): wardrobe WR02, radiator RD02 and ivory rug SR01 are now approved, making eight approved staff furnishing families. Current showroom is F63. Review the 75% scale DP01 lobby lamp variant, glass oil lamp and plain paper/pencil set. Separate detailed/game sources, new UVs/2K PBR bakes and fresh exports are provided. The supplied Sketchfab phone is a CC BY room-phone candidate, with preview/metadata inspected only. Actual Unreal glass, lighting, collision, room fit and performance remain pending. Do not rebuild approved masters or add a second bedside table.

## SQ05 · Staff wardrobe and radiator corrections · 11 October 2026

[Current review](staff-furniture-sq01-review.html): WR02 panels brought forward to a 6 mm inset, and RD02 pipes/collars now touch the floor. Current showroom is F62; the first rug stays SQ04. Sources, atlas/lightmap UVs, 2K PBR bakes, exports and preview downloads are updated. Requested dimensions measured in source and fresh exports; approved SQ03/SC01 and SQ04 history preserved. Await owner appearance review; actual Unreal integration remains pending. Do not rerun older approval publishers or add a second bedside table.

## SH01 · Staff wing hallways planned · 11 October 2026

[Plan](staff-hallways-sh01-plan.md). The owner chose the Level 1 staff wing
(East Wing, plan-left, behind the three staff doors) as the first hallway set:
floors, walls, ceilings, lighting and doors. Decisions: limestone upper walls
over dark W02 panelling, a lowered beam ceiling at about 3.2 m, a new brass
oil-lamp sconce, and medium-brown matte floor planks as a W02 exception. HF01
concepts remain unselected for the guest corridors.

Stage 1 is complete: [measured layout review](staff-hallways-sh01-review.html).
The owner also confirmed the HF01 D runner and the extras (decoration, name
plates, Staff only plates, Levels 2/3). The working copy
`review-media/staff-hallways-sh01/Hotel_Eden_SH01_Working.blend` is open in live
Blender and still matches UR03.

Owner decisions: ceiling O2 at 3.70 m throughout, room numbers on the name
plates for now, and the Level 3 household wing gets its own treatment later,
outside SH01. Stage 2 round 2 answers the owner's feedback:
- **Stone:** more varied.
- **Floor:** properly staggered planks, with WoodFloor040 added for comparison.
- **Runner:** an ornate 1.3 m Turkish runner from The Met (public domain).
- **Beams:** rustic and dark, keeping the 1.10 m spacing.

Round 3:
- **Approved:** the assembled planks and the rustic beams; the beam grain now runs
  along the beams.
- **Runner:** brightened.
- **End windows:** the owner's idea is implemented. Each original window is kept
  outside and lined inside with a stone-and-panel wall holding a small leaded
  window, its back finished as timber shutters. That allows ceiling O3 at 3.20 m.

Round 4:
- **Approved:** the runner and the window walls.
- **Ceiling:** 3.00 m (O4).
- **Beams:** thicker, 0.24 × 0.26 m, with a waxed sheen.
- **Stone:** rough-hewn rubble (Poly Haven `stone_wall`, CC0) with white lime
  mortar, replacing the squared blocks that read as bricks.

Round 5: the owner chose stone **C** (`Bricks100` with lime mortar). **Stage 2 is
complete**; the approved set is in `knowledge/hotel-eden-staff-hallways-sh01.md`.

**Stage 3 is complete** in the SH01 working hotel, which is saved:
- Assembled plank floor, with header boards at the seven turns.
- W02 walnut thresholds in all 19 doorways. The staff-door thresholds are notched round the jambs.
- Eight 1.3 m runners, 79.9 m in total, each with end bands made from the carpet's own end border.
- LF02 trimmed in the staff wing only, with an untrimmed copy kept.

**Stage 9 is complete: the staff wing is in the game.**
- **Approval:** the owner approved stage 8 round 2 ("It looks great").
- **Installed:** the staff wing is in Whispers `L_HotelEden_OC02` with sconce lights.
- **Player spawn:** the player now spawns in staff hall G, as requested.
- **Baseline:** SH01 is the installed baseline, with receipts in `review-media/hotel-unreal-sh01/`. The report
  is the stage 9 section of `staff-hallways-sh01-review.html`.
- **Windows build PK06** (owner asked, 12 October 2026): `review-media/hotel-build-pk06/Whispers-Hotel-Eden-PK06-Windows.zip`, starts in staff hall G. Recipe `hotel-build-pk06/`. Added `r.Shadow.Virtual.OnePassProjection.MaxLightsPerPixel=32` to Whispers `Config/DefaultEngine.ini` `[SystemSettings]` (23 local lights overlap in the wing). Nothing committed.

Next: owner play-through feedback on PK06.

## UR03 / PK05 · Current stone/seam repair and playable package · 11 October 2026

[Current repair, six comparisons and Windows download](hotel-repair-ur03.html). All 186 ordinary windows have full-depth stone reveals; main entrance overlaps, corridor wall/base/pier returns and walnut panel ends are repaired. Both low corners and all six supplied defect categories pass actual rendered native PIE player views. 60 resources / 192 placements changed; all 9,618 placements and OC02 furnishings remain. Final owner checkpoint: `review-media/hotel-repair-ur03/Hotel_Eden_UR03_Final_Owner_Current.blend`; reopened repaired fingerprints and recorded furnishings pass. PK05 full cook, packaged default-map NullRHI startup and ZIP CRC/SHA-256 pass. Packaged rendered close-view certification and final production optimization are separate. Read `../../knowledge/hotel-eden-repair-ur03.md`. Earlier UR02/PK03 and intermediate PK04 are historical.

## PK01 · Windows hotel playtest · 11 October 2026

[Download and launch instructions](hotel-build-pk01.html). Windows x64 Development build starts in L_HotelEden_OC02 with the existing player. Full cook, final stage/archive, default-map runtime launch, actual lobby/HUD capture and ZIP CRC/SHA-256 pass. Owner navigation observed; automated input/controlled performance benchmark deferred to preserve active play. Game default map is now the hotel; editor startup map retained. PK01 packages UI01/OC02 and does not advance the model baseline.

## Future Unreal updates · 11 October 2026

Use incremental imports from UR03: compare `review-media/hotel-repair-ur03/Export_Manifest.json`, `Unreal_Import_Checks.json` and `Runtime_Bindings.json`. Import only new/changed meshes and missing dependencies, update affected placements and reuse unchanged resources. Use saved-owner `live_source_fingerprint` values when comparing that fingerprint algorithm; rounded normal hashes can differ after generated mesh reload. Preserve engine lighting/player setup and owner edits; a placement-only move does not need mesh reimport. Packaging does not advance the snapshot. Read `../../knowledge/hotel-eden-repair-ur03.md` and `../../knowledge/hotel-eden-unreal-ui01.md`. Automatic synchronization is not implemented. Do not rerun the full UI01 assembler for a small update.

## UI01 · Playable Whispers hotel · 10 October 2026

[Hotel in Unreal](hotel-unreal-ui01.html). Installed the complete current OC02 hotel in Whispers at `/Game/Whispers/World/HotelEden/L_HotelEden_OC02`, with a lobby PlayerStart using the existing BP_WhispersPlayerCharacter and game mode. All 9,618 visible placements checked after save/reopen; actual possessed-player floor contact, walking (464.8 cm) and look input pass. Owner edits and removed settee preserved. Actual Unreal captures and editable installation scripts retained. Preview integration is verified; owner appearance approval and target-hardware performance remain separate.

## OC02 · Current owner furnishing layout · 10 October 2026

[Current owner change record](lobby-owner-changes-oc02.html) · [complete editable checkpoint](review-media/lobby-owner-changes-oc02/Owner_Furnishings_OC02.blend) · [exact hierarchy and placements](review-media/lobby-owner-changes-oc02/Current_Furnishing_Placements.json).

Owner removed the S03 settee, moved all four A03 chairs and the C03 table, shifted the reception rug, and rotated plus edited the fireplace rug's local mesh coordinates. Preserve child-object offsets, parent inverses and edited rug geometry; root-only reconstruction loses the actual arrangement. Current source is OC02. Previous LP02 images/exports/checks and the entries below are historical. Full saved copy reopens with all 10,708 object transforms and 10,196 mesh/UV/material-assignment records matching capture. Individual approvals unchanged; no new placement or Unreal validation claimed.

## LP02 · Fireplace lounge and owner furnishing changes · 10 October 2026

[Current fireplace lounge review](lobby-fireplace-lp02-review.html) · [complete editable hotel](review-media/lobby-fireplace-lp02/Hotel_Eden_LP02_Fireplace_and_Owner_Furnishings.blend) · [owner change audit](review-media/lobby-fireplace-lp02/Owner_Changes.md). Existing G01 fireplace and M02 mirror fitted in limestone, with seating/table/rug/floral urns/lanterns. Owner edits captured and all 10,148 existing meshes/materials/transforms preserved. Reopen, contact, clearance, both GLBs and 17 approved-model hashes pass. Individual approvals remain frozen; LP02 layout/palettes/stone await review. Static fire is appearance only; Unreal integration remains pending.

## LP01 · Lobby furnishings placed · 10 October 2026

[Current furnished lobby](lobby-placement-lp01-review.html) · [editable complete model](review-media/lobby-placement-lp01/Hotel_Eden_LP01_Furnished_Lobby.blend). 22 assemblies of approved game assets placed in QA02. Entire fireplace furnishing group excluded. Source approvals and 10,085 existing hotel meshes preserved. Reopened-file, contact, route, drawer and GLB checks pass. Artwork inserts and unbuilt signage remain pending; Unreal integration remains pending.

## QA02 · Lobby refinement · 10 October 2026

[Current review](lobby-quality-qa02-review.html) · [editable complete source](review-media/lobby-quality-qa02/Hotel_Eden_QA02_Refined_Complete.blend). QA02 implements the accepted lobby correction plan. Joinery 3,319,186 → 1,864,294 placed triangles (43.8% lower), smooth fitted iron terminals, exact W02 gallery/door finishes, continuous rear walnut fascia, fitted ivory north-glass termination, fuller gilt/curved textured ivy, cleaned stair stone and two exact redundant upright placements moved to history. Current complete source is review-media/lobby-quality-qa02/Hotel_Eden_QA02_Refined_Complete.blend. 9,514 other live meshes protected. Twenty export reimports, full 28-view inspection and shader/coverage checks recorded. Owner appearance approval, populated furniture checks and Unreal runtime validation remain pending.

## QA01 · Entire lobby quality pass · 10 October 2026

[Current quality report](lobby-quality-qa01-review.html): 28 actual views, shader/UV inspection, polygon inventory and 8,220 floor/soffit coverage probes. Two marble caps protruding through landing walls repaired; identical packed image copies consolidated. Current source: review-media/lobby-quality-qa01/Hotel_Eden_QA01_Cleaned_Complete.blend. Prior live state and original marble preserved. Six defects remain open and one finish reveal needs review. First priorities: smooth iron terminals, retopologize shared I10 masters and replace provisional gallery floor/door shaders. Degenerate stone-face removal failed normal preservation and was discarded. Furniture placement and Unreal validation remain pending. See editable Findings.json for exact affected assets and close criteria.

## SG01 · Entrance fit revision 2 · 10 October 2026

[Current review](ceiling-sg01-review.html). The rejected entrance edge now follows the retained I07 splayed wall boundary. Continuous beveled bronze/gilt collar, rounded cheek/arch junctions, fitted rail ends and cropped glass replace the floating straight termination. Current live file and all three LOD exports updated; source, normal bake and original history preserved. Actual saved live file reopens, six export round trips and all 9,815 protected hotel mesh hashes pass. LODs: 268,987 / 155,336 / 90,252 triangles; 12 sections / 11 materials. Owner appearance review and Unreal validation remain pending.

## SG01 · Backlit Eden glass ceiling · 10 October 2026

[Review](ceiling-sg01-review.html). Installed in live Blender by appending the fitted ceiling, preserving current hotel state. Three painted art-glass bays, north-end artwork, gilded botanical ribs, selective ivy and warm backlight proxies. LODs: 221,831 / 123,568 / 74,896 triangles. Separate 928,016-triangle sources and selected-to-active carving bake; six actual export reimports pass. Current file: review-media/ceiling-sg01/Hotel_Eden_SG01_Live_Complete.blend. Reference interpretations, native texture resolution and Unreal handoff are recorded. Owner appearance approval and Unreal validation pending.

# Whispers next session

## LF03 + GS09 — furniture-wall clearance and lighter staircase

[Current review](lobby-finish-lf03-review.html). Applied in live Blender: marked ground pillars removed on both sides; staircase 98,856 triangles, down 61%, with simpler iron scrollwork. Saved-model and exports pass. Owner appearance review, matching distance LOD and Unreal profiling remain pending.

## GS08 — matched rail curves and continuous ironwork

[Review](grand-staircase-gs08-review.html). Complete I10 v003 + GS08 hotel and editable stair layer: shared rail/base curves, full-length fitted ironwork, smooth restored scrolls and corrected upper cap. Saved-file/export checks pass; owner and Unreal approval pending. Based on the last saved GS07 scene; no live unsaved scene replaced.

## U01 approved — 5 October 2026

The umbrella stand, two trays and three umbrellas are approved. Exact reviewed sources, game meshes, 1K maps and exports are frozen in [Approved Furnishings](approved-furnishings.html#FUR-028) with an [approval receipt](approved-media/umbrella-u01/Approval.json). Entrance placement and Unreal validation remain pending.

## GS07 — rearward staircase and continuous stone

[Review](grand-staircase-gs07-review.html). Current I10 v003 + GS07 complete hotel: moved 4.10 m back to the second-floor edge, rear guards removed and stair undersides/rear wall filled with seamless stone. Editable layer and verified GLB/FBX available. Owner and Unreal approval pending.

## U01 — umbrella stand with three umbrellas

[Review](umbrella-u01-review.html). Stand, two removable trays and three closed umbrellas; 8,657 triangles, one shared 1K baked atlas. UV/export/contact checks pass. Owner approval, entrance placement and Unreal validation pending.

## GS06 — rail and runner correction

[Review](grand-staircase-gs06-review.html). Slender rounded stone curb and re-fitted flared runner. Preserved I10 v003 hotel; source and game files are real Workspace files. Visual approval and Unreal validation pending.

## GS05 — raised stone curb correction

[Review](grand-staircase-gs05-review.html). Current I10 v003 + GS05 fitted hotel. GS03 rejected: round pads and bronze lower rail. Correct raised stone sidework and continuous curved starter return. Owner and Unreal review pending. Assets on D: through a Workspace junction.

## GS04 — raised stone curb correction

[Review](grand-staircase-gs04-review.html). Current I10 v002 + GS04 fitted hotel. GS03 rejected: round pads and bronze lower rail. Correct raised stone sidework and continuous curved starter return. Owner and Unreal review pending. Assets on D: through a Workspace junction.

## GS03 · signature staircase revision · 4 October 2026

[Review](grand-staircase-gs03-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs03/Hotel_Eden_GrandStair_GS03_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs03/GS03_Game_and_Source.zip). GS02 Changes requested. Reference-led volute cast newels, united marble/stone foot supports, continuous lower rails and 45 carpet rods. 548,541 LOD0 / 228,549 LOD1 triangles. Visual approval and actual Unreal verification pending.

## GS03 · signature staircase revision · 4 October 2026

[Review](grand-staircase-gs03-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs03/Hotel_Eden_GrandStair_GS03_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs03/GS03_Game_and_Source.zip). GS02 Changes requested. Reference-led volute cast newels, united marble/stone foot supports, continuous lower rails and 45 carpet rods. 554,709 LOD0 / 230,273 LOD1 triangles. Visual approval and actual Unreal verification pending.

## GS02 · staircase corrections · 4 October 2026

[Review](grand-staircase-gs02-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs02/Hotel_Eden_GrandStair_GS02_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs02/GS02_Game_and_Source.zip). GS01 rejected; GS02 has bowed treads, rounded wool folds, cast gilt relief and dark iron scrolls. 438,490 LOD0 triangles / 167,824 LOD1. Visual approval and actual Unreal validation pending.

## GS01 · grand staircase replacement · 4 October 2026

[GS01 review](grand-staircase-gs01-review.html) and [complete fitted hotel](review-media/furnishings-staircase-gs01/Hotel_Eden_GrandStair_GS01_Complete.blend). Old fitted staircase replaced and gallery guards opened. Eden Stonework, marble, exact W02 and E01 maps; UV0/UV1, shared 2K ornament bake, 97,202 realized triangles. Local export and 53 fit rays pass, with 9,327 unrelated meshes preserved. Visual approval and actual Unreal validation pending. [Source/game package](review-media/furnishings-staircase-gs01/GS01_Game_and_Source.zip).

## F44 · FUR-024 P03 stair-side plant approved · 4 October 2026

The owner approved P03 with “approved.” The exact reviewed Blender source, game exports, 1K maps, LODs and comparisons are frozen in [Approved Furnishings](approved-furnishings.html#FUR-024), with a [SHA-256 approval receipt](approved-media/plant-p03/Approval.json). P01 and P02 remain Changes requested. Unreal placement, lighting and runtime validation remain pending.

## F42 · FUR-024 P03 fuller canopy · 4 October 2026

The owner said P02 was much better but still a little sparse. [P03 review](plant-p03-review.html) puts the actual P03 game mesh beside the owner stair crop and includes an identical-camera [P02/P03 density comparison](review-media/furnishings-plant-p03/P02_to_P03_density_comparison.png). Ten added fronds fill the middle and lower canopy: 48 fronds, 4,224 leaflets and 38,464 triangles in five UV-mapped meshes. [Editable source and game package](review-media/furnishings-plant-p03/FUR-024_P03_Source_and_Game.zip) includes the source Blender file, FBX/GLB, 1K maps and leaflet LODs. GLB round trip passed; Unreal fit, shading and performance remain pending. P03 is Ready for review, with no approval implied. P02 remains the preserved prior revision with Changes requested.

## F39 · FUR-024 P02 side-by-side review · 4 October 2026

The owner rejected P01 because its fern clump on bare poles did not resemble the stair plant. [P02 review](plant-p02-review.html) begins with the supplied reference beside the actual game-mesh render at comparable plant height. P02 has a taller layered pinnate canopy, 38 curved fronds, 3,344 fine leaflets, slim canes and a smaller planter. [Editable source and game package](review-media/furnishings-plant-p02/FUR-024_P02_Source_and_Game.zip) includes Blender, FBX, GLB, original 1K leaf maps and two leaflet LODs. GLB reimport confirms five UV-mapped meshes and 31,024 triangles. P02 awaits owner design review; actual Unreal lighting, hotel placement and runtime profiling remain pending. P01 is retained as Changes requested with its [failure comparison](review-media/furnishings-plant-p01/P01_reference_failure_comparison.png).

## F35 · fern and planter P01 ready for review · 4 October 2026

[FUR-024 P01](plant-p01-review.html) follows the owner's stair-side plant crop with a tall fern-like crown, slender stems and a custom pale ceramic planter. The [editable source and game package](review-media/furnishings-plant-p01/FUR-024_P01_Source_and_Game.zip) contains the CC0 Poly Haven scan, 2K game foliage maps, a 1K profile bake for the planter, Blender, FBX and GLB. GLB round trip confirms nine UV-mapped meshes and 6,740 triangles. P01 awaits owner review; hotel placement, Unreal material setup and in-scene foliage overdraw remain pending. The 16 approved furnishing families are unchanged.

## F34 · mirror M02 approved · 4 October 2026

The owner approved the M02 mirror. Its exact scanned-gilt source, 938-triangle game model, maps, previews and exports are frozen with [SHA256 approval hashes](approved-media/mirror-m02/Approval.json). [Approved Furnishings](approved-furnishings.html#FUR-020) now holds the mirror; M01 remains Changes requested. Fireplace mounting, live Unreal reflection, texture streaming and runtime performance remain pending.

## F32 · mirror M02 from scanned gilt frame · 4 October 2026

The owner rejected M01's procedural ornament as poor. [M02 mirror review](mirror-m02-review.html) uses a CC0 Poly Haven scanned antique gilt frame with crisp baked normal-map bead and carved molding detail. The 938-triangle portrait mirror has Blender, FBX, GLB and original source maps in its [game package](review-media/furnishings-mirror-m02/Mirror_M02_Game_and_Source.zip). M02 awaits owner review; Unreal reflection, fireplace placement and texture streaming remain pending.

## F30 · lobby requirement cleanup and mirror M01 review · 4 October 2026

The owner removed FUR-016 seating-area lamp and FUR-019 lobby curtain/drapery from active requirements. [Mirror M01](mirror-m01-review.html) is ready for design review from the owner fireplace crop: a 580-triangle UV game mesh with separately authored 16-bit height and normal ornament maps and baked PBR textures. [Editable source and game package](review-media/furnishings-mirror-m01/Mirror_M01_Game_and_Source.zip) are available. M01 is unapproved; Unreal reflection, mantel fit, mounting and runtime profiling remain open.

## F29 · entrance runner E01 approved

The owner approved the E01 carpet image and baked game model: “The carpet is approved.” Exact source, maps, exports, previews and SHA256 receipt are frozen in [Approved Furnishings](approved-furnishings.html#FUR-018). The entrance route, door swings, Unreal import and texture LOD still need checking. The R02 shared lobby rug remains approved independently.

## F28 · entrance runner E01 ready for image and model review

The owner approved R02 shared lobby rug; its exact game source and package are frozen in [Approved Furnishings](approved-furnishings.html#FUR-017). [Review the entrance runner E01](entrance-runner-e01-review.html), based on the owner front-lobby reference: burgundy field, antique-gold border, 450-triangle baked game master, 2K maps and retained Carpet001 detail UV. E01 image and model await approval. Entrance fit, door swing, Unreal import and texture LOD remain pending.

## F26 · shared lobby rug R02 ready for model review

The R01 rug image and ambientCG Carpet001 material are owner approved. [Review the R02 baked game rug](rug-r02-review.html): one 450-triangle UV-unwrapped master for seating and reception, with 2K Base Color/ORM/normal, a second UV channel for close woven detail, preserved editable source, FBX and GLB. Local export round trips pass. R02 model approval, both lobby footprints, Unreal import and final texture size remain pending.

## F25 · DP01 desk props approved

All four desk props are approved: lamp, call bell, quill/inkwell and closed ledger. The exact DP01 pack is frozen with an approval receipt and moved out of Development into [Approved Furnishings](approved-furnishings.html#FUR-015), newest first. The shared 2K atlas and 1K glow mask are preserved. Unreal integration and final desk placement remain pending.


## F24 · reception desk props DP01

[Review the four-prop pack](desk-props-dp01-review.html): blueprint-led lamp, bell, quill/inkwell and closed ledger, four independent meshes and one shared 2K PBR atlas. 1K emission mask. UVs and high-to-low bake completed; portable exports verified. Ready for owner review; Unreal integration pending. Updated texture policy: 1K small/distant, 2K close-up, 4K detailed important. Existing approvals preserved.


## Furnishings F24 / shared lobby rug R01 image / 4 October 2026

[Review the overhead rug image](rug-r01-review.html) before any PBR or 3D work. The same ivory and faded-burgundy carpet design is proposed beneath both fireplace seating and reception. R12 is the owner lobby reference. A carpet-specific CC0 PBR candidate is recorded for the later material pass; no maps have been applied. Nine furnishing families remain approved.


## Furnishings F23 / S04 sconce and C03 table approved / 4 October 2026

The owner approved the exact S04 wall sconce and C03 coffee table. Both are in [Approved Furnishings](approved-furnishings.html) with frozen files and SHA256 receipts. Nine furnishing families are approved. S01-S03 and C01-C02 remain Changes requested. Room placement, Unreal import and runtime testing are separate next steps.


## Furnishings F22 / continuous wall sconce S04 / 4 October 2026

The owner rejected S03 because the backplate edge showed individual flat surfaces in a close image. [Review S04](sconce-s04-review.html): a continuous curved contour and smoothed depth edge, with 54,549 source triangles baked onto a 14,872-triangle game mesh. S01-S03 are Changes requested. S04 needs owner visual review and Unreal import, lighting and runtime checks.


## Historical furnishings F20 · high-to-low wall sconce S03 · 4 October 2026

The owner rejected S02 for its angular close-up scroll and instructed a beveled high-poly to reduced game normal bake. [Review S03](sconce-s03-review.html): 24,609 source triangles, 8,612 game triangles, selected-to-active tangent normal and 2K base/ORM maps. Saved Blender and FBX/GLB round trips pass. S01/S02 remain Changes requested; S03 needs owner visual review and Unreal import, room fit and runtime checks. The rule is recorded in [Hotel Eden model quality](../../knowledge/hotel-eden-model-quality.md).

## Chandelier CH03 approved / F20

The owner approved CH03 on 4 October 2026. It is frozen in [Approved Furnishings](approved-furnishings.html#FUR-013) with an exact-file receipt; seven furnishing families are approved. Prior CH01/CH02 remain Changes requested. Final hotel placement and actual Unreal testing remain pending.


## Furnishings F19 / chandelier CH03

[Review CH03](chandelier-ch03-review.html): aged honey glass, creamy bulb diffusion and restrained material wear, 512 main maps and 256 colored emission map. The established 512 budget remains; a new gameplay view checks the material correction. CH02 changes requested; CH03 awaits approval. Every requirement now records a provisional viewing-role budget. 4K requires a documented reason. Existing approved masters remain preserved.


## Furnishings F18 / chandelier CH02

[Review CH02](chandelier-ch02-review.html): amber orange-brown stained glass, reduced glow, 512 main maps and 256 glow mask. Gameplay-scale comparison selected 512 over 1K. CH01 changes requested; CH02 awaits approval. Every requirement now records a provisional viewing-role budget. 4K requires a documented reason. Existing approved masters remain preserved.


## Historical furnishings F18 · wall sconce S02 · 4 October 2026

The owner rejected S01 as too basic and blocky for close viewing and set a
project-wide quality rule: visible models must be beautiful at inspection
distance and optimized for Unreal. The rule is in
[Hotel Eden model quality](../../knowledge/hotel-eden-model-quality.md).
FUR-014 S01 and S02 are Changes requested; [S02](sconce-s02-review.html) is preserved
as revision history with refined metalwork, leaded glass and baked surface detail.
It is 4,170 LOD0 triangles with 2K base-color, ORM and normal maps. Saved Blender,
FBX and GLB structural checks pass. Owner approval, room fit, lighting and
actual Unreal import remain pending. Preserve F17 chandelier CH01 and C03.

## Furnishings F17 / chandelier CH01

[Chandelier review](chandelier-ch01-review.html): Customuse source repaired and optimized, unique UVs and 4K bake. Ready for visual approval; actual Unreal validation and fit remain pending. Six approved families preserved. C03 unchanged. Extra tables, fire screen, tools and mantel clock removed.


## Historical furnishings F16 · wall sconce S01 · 4 October 2026

The owner supplied a dimensional sconce reference. FUR-014 S01 now appears in
the Furnishings development tab with a faceted hexagonal lantern, bronze curved
support, warm amber glazing, 2,644-triangle UV-unwrapped game mesh, baked 2K
maps, editable Blender source and FBX/GLB exports. [Review S01](sconce-s01-review.html).
S01 was initially ready for review but was rejected for close-view quality;
the current revision is S03 above. None is approved. Room quantity,
placement and actual Unreal lighting/import remain open. Six approved families
remain unchanged.

## Workspace cleanup and ivy visual approval · 4 October 2026

The Hotel Eden card now has six main tabs: Project overview, Style guide,
Building and courtyard, Furnishings — Development & Approval, Approved
Furnishings, and Archive. The development register opens by default for review
and prioritization. Superseded review pages and the
outdated R05 queue are in the dated archive; current reviews and editable model
sources remain linked from the consolidated tabs.

The owner likes IV01's appearance. The next ivy task, after this cleanup, is to
plan full Whispers integration and measure the populated level on the RTX 3060
target. The visual approval does not certify that performance target. [Current
building and ivy status](hotel-design.html#ivy). Furnishing C03 remains ready
for owner review and is not yet approved.

## Furnishings F15 · oak pedestal table C03

C02 was rejected. The detailed owner blueprint governs C03: four scroll feet, acanthus detail, reeded pedestal, ogee top, natural oak. 16,820 runtime triangles and 4K PBR bake. [Review C03](coffee-c03-review.html). C03 awaits approval in Development; six earlier families remain Approved. Actual Unreal testing and hotel placement remain pending.

## Furnishings F14 · coffee table C02 review

C01 was rejected for the wrong silhouette. C02 follows the owner crop of R08: thin plain top, slender turned stem and three curved feet. The 5,936-triangle baked game asset and UCX FBX are [ready for review](archive/revisions_2026-10-04/coffee-c02-review.html), still in Development. Six earlier furnishing families remain Approved. Final quantity/placement and actual Unreal validation are pending.

## Furnishings F13 · A03 approved; coffee table C01 review

The owner approved A03; exact game/source files and SHA256 receipt are in `approved-media/armchair-a03`. Six furnishing families are approved. C01 is a round walnut coffee table for R08 fireplace seating, with a 6,372-triangle baked game asset and UCX FBX. [Review C01](archive/revisions_2026-10-04/coffee-c01-review.html). Final quantity/placement and actual Unreal validation are pending.

## Furnishings F11 · armchair A03 review

A01 was rejected against the R08 fireplace reference. A03 is a new CC0 Victorian chair proposal with textured upholstery, baked green/walnut base color, source roughness/normal, 5,626 triangles and FBX collision. [Review A03](archive/revisions_2026-10-04/armchair-a03-review.html). Five approved families remain unchanged. Actual Unreal import and design approval are pending.

## Furnishings F10 · approved S03; armchair A01 review

The owner approved Victorian settee S03, including its baked game asset. Exact approval copies and hashes are in `approved-media/settee-s03` and `C:/AI_Modelling/hotel_eden/approved/furnishings/Settee_S03`. [Armchair A01 review](archive/revisions_2026-10-04/armchair-a01-review.html) is next: forest-green photographed velvet, carved walnut scroll frame, reduced game mesh with baked maps and collision FBX. A01 design approval, room placement and actual Unreal integration remain pending. [F10 showroom](review-media/furnishings-a01/Hotel_Eden_Furnishings_F10.blend).

## Furnishings F09 - rebuilt settee S03 review

S01 and S02 were rejected for fabric quality and non-Victorian sides. S03 uses scrolled walnut arm fronts, narrow padded arm caps, tailored panels, a carved crest and apron, and photographed Poly Haven velvet. R08 remains the lobby appearance target. Approved furniture remains unchanged; there are 92 active families and 27 lobby requirements.

Owner policy: every model must be UV-unwrapped, baked and optimized as an Unreal game asset. [Settee S03 review](archive/revisions_2026-10-04/settee-s03-review.html) is the current work: burgundy two-seat upholstery, walnut frame, baked maps and a reduced game mesh with an Unreal collision FBX. Design approval, hotel placement and actual engine integration remain pending. [F09 showroom](review-media/furnishings-s03/Hotel_Eden_Furnishings_F09.blend).

## Furnishings F08 - rebuilt settee S02 review

S01 was rejected for smooth fabric and detached-looking arms. S02 uses continuous upholstered arms, better timber connections, a fuller crest and stronger napped fabric. R08 fireplace seating is the appearance target. Approved furniture remains unchanged; there are 92 active families and 27 lobby requirements.

Owner policy: every model must be UV-unwrapped, baked and optimized as an Unreal game asset. [Settee S02 review](archive/revisions_2026-10-04/settee-s02-review.html) is the current work: burgundy two-seat upholstery, walnut frame, baked maps and a reduced game mesh with an Unreal collision FBX. Design approval, hotel placement and actual engine integration remain pending. [F08 showroom](review-media/furnishings-s02/Hotel_Eden_Furnishings_F08.blend).

## Furnishings F07 - cabinet approved; settee S01 review

Rear key/mail cabinet K01 is approved and moved to [Approved furnishings](approved-furnishings.html). Receptionist chair FUR-003 is removed from the active requirements and showroom. There are 92 active families and 27 lobby requirements.

Owner policy: every model must be UV-unwrapped, baked and optimized as an Unreal game asset. [Settee S01 review](archive/revisions_2026-10-04/settee-s01-review.html) is the current work: burgundy two-seat upholstery, walnut frame, baked maps and a reduced game mesh with an Unreal collision FBX. Design approval, hotel placement and actual engine integration remain pending. [F07 showroom](review-media/furnishings-s01/Hotel_Eden_Furnishings_F07.blend).

## Furnishings F06 - approved desk and fireplace; cabinet K01 review

The owner approved the standing desk D02 / Game G01 and fireplace FP02 / Game G01, including its installed grate and logs. They now appear only in [Approved furnishings](approved-furnishings.html); their exact game files and approval receipt are preserved. Earlier desk D01 remains historical.

[Rear key / mail cabinet K01](archive/revisions_2026-10-04/cabinet-k01-review.html) is the current development review: 48 compartments, walnut and brass, separate sample keys and envelopes, unique UVs and baked game textures. The owner confirmed 48 compartments; room labels 01-48 and mounting height remain proposed. [F06 showroom](review-media/furnishings-k01/Hotel_Eden_Furnishings_F06.blend) separates approved masters from development. Lobby placement and Unreal integration remain pending.

## Furnishings F05 · UV-unwrapped and baked game variants

[Game asset review](archive/revisions_2026-10-04/game-asset-review.html) provides final triangle counts, matching high/low previews, UV layouts, baked texture maps, Blender game meshes, preserved bake sources and FBX/GLB downloads. [F05 showroom](review-media/furnishings-game-g01/Hotel_Eden_Furnishings_F05.blend) now displays the baked game variants. Detailed desk D02, fireplace FP02 and approved D01 are preserved; design approvals are unchanged.

The production order is reduced mesh → final UVs/triangulation → bake → export. Desk drawers remain independent. GLB export round trips pass; actual Unreal material/collision/gameplay integration remains separate. Read the [production guide](furnishings/game_g01/README.md).

## Furnishings F04 · used and maintained fireplace

[Fireplace FP02](review-media/furnishings-f04/Hotel_Eden_Lobby_Fireplace_FP02.blend) has a soot-blackened interior, G01 iron log grate, three logs and charcoal/ash dressing. The exterior limestone remains clean and maintained with restrained aging. Stone geometry and dimensions are unchanged. [Review](furnishings-development.html) · [F04 showroom](review-media/furnishings-f04/Hotel_Eden_Furnishings_F04.blend) · [Model guide](furnishings/f04/README.md).

FP02 and reusable G01 are Ready for review; FP01 is Changes requested and preserved. D02 standing reception and exact D01 approval remain unchanged. Twenty-five other lobby pieces are Planned. Grate is included in FP02; do not place a duplicate over it. Fire VFX and engine baking remain later work.

## Furnishings F03 · standing reception and fireplace · 3 October 2026

The receptionist stands to greet guests. [Desk D02](review-media/furnishings-f03/Hotel_Eden_Reception_Desk_D02.blend) uses the continuous 1.12 m counter; the former 760 mm seated surface is removed. All remaining desk geometry and six functioning drawers are preserved. The owner approved D01's design; its exact source stays in [Approved furnishings](approved-furnishings.html), with the subsequent standing correction clearly noted. D02 is the current review candidate, not an automatic new approval.

[Fireplace FP01](review-media/furnishings-f03/Hotel_Eden_Lobby_Fireplace_FP01.blend) is the next lobby piece: pale carved limestone mantel, hearth and recessed brick-lined firebox, 2.10 × 0.85 × 1.55 m. Review the [updated development tab](furnishings-development.html), [F03 showroom](review-media/furnishings-f03/Hotel_Eden_Furnishings_F03.blend) and [design notes](furnishings/f03/README.md). Grate, tools, mirror, clock and fire effects remain separate. Twenty-six other lobby pieces remain Planned; the 93-family register is retained. I09 and older model deliveries are unchanged.

Current next step: review the standing correction and fireplace design, then develop the separate fireplace grate and coordinate seating. Saved-model checks pass; engine baking, collision, interaction and installed room-fit checks remain separate work.

## Historical reception desk D01 · furnishings F02 · 3 October 2026

[Review the reception desk](furnishings-development.html): five paneled front bays, carved/fluted pilasters, rounded walnut counter, six independently opening drawers, two open shelf bays and a 760 mm central writing surface. The owner selected the central seated workspace. Proposed overall size: 4.00 × 0.85 × 1.12 m; placement into I09 is pending.

Open the [standalone desk](review-media/furnishings-f02/Hotel_Eden_Reception_Desk_D01.blend), [F02 showroom](review-media/furnishings-f02/Hotel_Eden_Furnishings_F02.blend), or [controls and design notes](furnishings/reception-d01/README.md). FUR-001 is **Ready for review**, not approved. The next step is owner review of shape, finish and staff-side layout; the other 27 lobby pieces remain Planned. Preserve F01 and I09. Blender drawer operation is implemented; Unreal interaction is not yet integrated.

## Furnishings F01 · lobby first · 3 October 2026

Open [Furnishings — Development & Approval](furnishings-development.html) for the 93-family hotel backlog and 28-piece lobby milestone. [Approved Furnishings](approved-furnishings.html) is empty until the owner approves an exact asset revision. The [Blender showroom](review-media/furnishings-f01/Hotel_Eden_Furnishings_F01.blend) contains empty labeled stations, six expansion zones and separate development/approved collections. No furniture has been modeled or placed.

Start with **FUR-001 Reception desk**, using R09/R10 and a measured I09 reception footprint. Continue cabinet/chair, seating, fireplace, lighting/textiles and decoration. Maintain `furnishings/register.json`, regenerate both tabs, and keep approval separate from hotel placement and engine readiness. Read the [workflow and source guide](furnishings/README.md). The working file is under `D:/AI_Modelling/hotel_eden/working/furnishings_F01/model/`.

## Current fitted building and interior · I09 · 3 October 2026

[Whole-hotel geometry and material-readiness review](interior-i09-review.html): facade/bay/storey overlaps, roof internal faces, window-trim junctions and upper-gallery finish gaps repaired. Complete coverage, window/door placement, closed topology and shared SurfaceMetres tiling checks pass. Review includes all-storey plans and temporary checker views.

Use the [complete I09 hotel](review-media/interior-i09/Hotel_Eden_Interior_I09.blend), [compact interior kit](review-media/interior-i09/Hotel_Eden_Interior_Kit_I09.blend), [current common window library](review-media/interior-i09/Hotel_Eden_Window_Assemblies_I09.blend) and [material-start guide](review-media/interior-i09/Review.md). Keep one fitted host. I08 and older deliveries are historical. Final textures and engine/lightmap checks follow separately. See [permanent model standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I08 · 3 October 2026

[Entrance window removal and wall/soffit closure](archive/revisions_2026-10-04/interior-i08-review.html): both rejected tall rectangular tower windows, complete inside lightwells and outside window trims/sills removed. Full-depth stone and flat ceilings are joined into existing hosts; continuous cornices and I07 coved vault retained. All 268 remaining windows and saved-model regressions pass.

Use the complete I08 hotel (snapshot retired), compact interior kit (snapshot retired), current I08 window library (snapshot retired) and [inspection guide](review-media/interior-i08/Review.md). Numpad 0 opens the restored west wall/soffit camera. The compact kit requires the fitted I08 host. Keep one complete fitted hotel. I07 and older libraries/models are historical. See [permanent model standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I07 · 3 October 2026

[Entrance vault and wall transition](archive/revisions_2026-10-04/interior-i07-review.html): tangent-continuous coved shoulders, gently splayed and joined stone cheeks, a continuous dressed entrance head and returned cornices. The full windows, I06 shared stone window assemblies and outward roof/composition remain. Saved-model roof, exterior visibility, window and interior/door checks pass.

Use the complete I07 hotel (snapshot retired), compact interior kit (snapshot retired) and [inspection guide](review-media/interior-i07/Review.md). Numpad 0 opens the close junction camera. The compact kit requires the fitted I07 host. The I06 window library (snapshot retired) is unchanged. Keep one fitted hotel. See [permanent model standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I06 · 2 October 2026

[Complete window depth and inside stone assemblies](archive/revisions_2026-10-04/interior-i06-review.html): all 270 exterior glazed openings reviewed in the fitted hotel; shared inside limestone surrounds, deep sills and fixed Gothic tracery. The 180/400/600 mm hosts have fitted depths, including eight corrected bay panes. Tower/dormer/roof openings are real apertures. Two-sided window, entrance and interior regression checks pass. All earlier I05/I04 repairs remain.

Use the complete I06 hotel (snapshot retired), common window library (snapshot retired), interior kit (snapshot retired) and [inspection guide](review-media/interior-i06/Review.md). Numpad 0 shows the opening inside-window view; saved Windows scenes cover main families. The kit needs this corrected host. Keep one exterior assembly. Final texture maps and engine finishing follow. See [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I05 · 1 October 2026

[Entrance quality pass](archive/revisions_2026-10-04/interior-i05-review.html): obsolete entrance piers/gallery end walls removed, tower backs fitted, complete pointed window reveals and inside tracery, full lobby vault below the existing roof, closed ceiling/side returns, continuous stone floor and connected gallery rails. Reopened entrance and interior regression checks pass. Earlier I04 nursery, Grande, wall-seam and Meredith office repairs are retained.

Use the complete I05 hotel (snapshot retired), interior kit (snapshot retired) and [inspection guide](review-media/interior-i05/Review.md). Numpad 0 shows the opening entrance camera; three saved Entrance Quality views are available. The kit requires this corrected host. Keep one exterior assembly. I04 and all original exterior/roof sources remain. Final SG03 texture maps and furnishing follow. See [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I04 · 1 October 2026

[Interior quality pass](archive/revisions_2026-10-04/interior-i04-review.html): nursery/court corridor surfaces combined, missing lobby/Grande ceilings filled, floor thresholds/plinth strips repaired and horizontal partition bands joined. Coverage passes for 217 room/corridor regions and 41,810 floor samples, with zero detected missing surface area on all three levels within tolerance. Saved wall topology, tiling UVs, all openings, privacy routes, component controls and complete facade fit pass.

Use the complete I04 hotel (snapshot retired), interior kit (snapshot retired) and [quality guide](review-media/interior-i04/Review.md). Three saved Quality scenes expose nursery, lobby and Grande cameras. I03 and all exterior/roof sources are preserved. The kit requires a corrected I03/I04-derived host; never overlay complete hotel models. Final SG03 materials and furnishing remain separate. Follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I03 · 1 October 2026

[Interior update](archive/revisions_2026-10-04/interior-i03-review.html): marked lobby/bay walls removed, horizontal surfaces fitted inside the facade, obsolete flat bay fields cropped, ground surfaces fitted around plinths and Meredith's office entry aligned. The saved model detects zero interior/facade intersections across 21,824 visible facade mesh instances. The same check detects 10,628 intersecting faces in I02. Window, door, void, topology and toggle checks pass.

Use the complete I03 hotel (snapshot retired), interior kit (snapshot retired), [fit guide](review-media/interior-i03/Review.md) and [surface check](review-media/interior-i03/Surface_Audit_I03.json). Kit append needs an I03-corrected host. Never overlay complete hotel models. Current R07 remains; I02 and original sources are preserved. Continue SG03 furnishings separately and follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Superseded fitted building and interior · I02 · 1 October 2026

Open [Interior update](archive/revisions_2026-10-04/interior-i02-review.html) for the corrected interior
fitted to the E14 facade and current R07 roof. Continuous perimeter skins and
forecourt backing strips are removed; five partition tips fit solid window jambs.
All 182 building window interfaces pass 6,811 saved-geometry samples, with four
clear side entrances. Three fitted floor presets retain the actual exterior.
Use the complete I02 hotel (snapshot retired),
interior-only kit (snapshot retired),
[review guide](review-media/interior-i02/Review.md) and
[fit checks](review-media/interior-i02/After_Fit_Audit.json).
The saved architectural/control checks pass. I01 and all exterior/roof sources
remain preserved. SG03 finishes and furnishing follow; keep exterior walls
outside INTERIOR in all later revisions. Follow the
[permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Current roof · R07 window correction · 1 October 2026

Open [Roof update](roof-r07-review.html) for the removal of twenty lower tower
windows on the south/lake and inward faces. Matching solid stone closes the
four affected panels; front and outer rows remain symmetrical.
Use the [R07 hotel model](review-media/roof-r07/Hotel_Eden_Roof_R07.blend),
[West/East fitted tower assets](review-media/roof-r07/Gothic_Roof_Towers_R07_Fitted.blend),
[viewing guide](review-media/roof-r07/Review.md) and
[saved checks](review-media/roof-r07/Saved_Checks.json).
Fourteen roof sections and eight detail groups per tower remain hideable.
The [R06 review](archive/revisions_2026-10-04/roof-r06-review.html) is preserved. I04 now combines this roof with the corrected interior; use its complete
model or compact interior kit for the fitted assembly.
Follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).


## Previous roof towers · R06 on R05/E14 · 1 October 2026

Open [Roof update](archive/revisions_2026-10-04/roof-r06-review.html) for two detailed Gothic outer-front
towers modeled from the owner's attached perspective and technical references.
The paired towers have crocketed pinnacles, carved castellated parapets,
pierced rose gables, hollow glazed lanterns, physical slate courses and iron
finials. Seven detailed filigree arrays replace the plain ridge cresting.
Use the [hotel Blender model](review-media/roof-r06/Hotel_Eden_Roof_R06.blend),
[standalone tower master](review-media/roof-r06/Gothic_Roof_Tower_R06_Master.blend),
[viewing guide](review-media/roof-r06/Review.md) and
[saved checks](review-media/roof-r06/Saved_Checks.json).
The whole roof, either tower and eight detail families per tower are hideable.
The corrected R05 dormers, E14 exterior and existing entrance towers remain.
R05 and earlier sources are preserved. Engine optimization/export remains
separate. Follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Previous interior · I01 · 1 October 2026

Open [Interior update](archive/revisions_2026-10-04/interior-i01-review.html) for the full-height C08
architectural interior inside E14/R05. Use INTERIOR > LEVEL 01/02/03 > Floors,
Walls, Ceilings, Doors and Stairs in Blender; saved open-ceiling level scenes
provide cutaways. Compact interior kit (snapshot retired)
and complete model (snapshot retired) share
approved door assets. Read [controls and continuation guide](review-media/interior-i01/Review.md)
and [saved checks](review-media/interior-i01/Saved_Checks.json).
Detailed SG03 finishes and furniture remain the next phase; schematic reservations
are separate and excluded by default. Follow the
[permanent standards](../../knowledge/hotel-eden-permanent-standards.md).


## Previous roof and exterior · R05 on E14 · 1 October 2026

Open [Roof update](archive/revisions_2026-10-04/roof-r05-review.html) for the dormer-placement correction.
Eight wing dormers are relocated into mirrored, balanced stations, with clear
faces and rebuilt host junctions. All twelve dormers pass 15,252 placement samples
and 3,468 saved-mesh aperture rays without neighboring-roof intrusion or obstruction.
See [review and controls](review-media/roof-r05/Review.md),
[dormer placement checks](review-media/roof-r05/Dormer_Placement_Checks.json),
[saved aperture checks](review-media/roof-r05/Saved_Dormer_Checks.json) and
[saved geometry checks](review-media/roof-r05/Saved_Checks.json).
Two open courts, fourteen roof sections, four saved visibility scenes and E14
geometry remain. R04 and earlier sources are preserved. Exact appearance remains
for visual review; detailed materials and game export are later work.
Follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Previous roof and exterior · R04 on E14 · 30 September 2026

Open [R04 archive](archive/revisions_2026-10-04/roof-r04-review.html) for the preserved baseline before the reported dormer clipping. R05 supersedes its dormer placement. Both side courtyards remain open. The Blender file has one parent to hide every roof, fourteen independent sections and four saved complete/hidden/cutaway scenes. Read [roof controls and review](review-media/roof-r04/Review.md), [saved geometry checks](review-media/roof-r04/Saved_Checks.json) and [visibility/preservation evidence](review-media/roof-r04/Visibility_Preservation_Checks.json). All E14 geometry is retained; two existing tower roofs now share the charcoal slate material. E14 and R03 originals remain preserved. R04 is retained for comparison; use R07 for the current review. Detailed materials and game export remain later work. Follow the [permanent standards](../../knowledge/hotel-eden-permanent-standards.md).

## Current exterior · E14 · 30 September 2026

Open [Exterior update](exterior-e14-review.html) for four approved single side doors, complete large/slim/inside corner details and 42 vertical kit piers with fitted stringcourse/cornice transitions. All 152 window aperture positions remain aligned and unchanged. Read the [E14 review](review-media/exterior-e14/Review.md), [saved checks](review-media/exterior-e14/model-checks.json) and [permanent standards](../../knowledge/hotel-eden-permanent-standards.md). E13 and the C08 interior study remain preserved; the four exterior door widths/centres now follow E14. R03 stays hidden in the preserved E14 source; use the R07 model for the current roof. Engine production remains separate.

## Interior style guide · SG03 · 30 September 2026

Before skinning, furnishing or decorating interiors, open [Style guide](style-guide.html)
and read [the agent companion](Interior_Style_Guide.md), including its Interior
production brief. F01–F04 retain the foundation and reuse/performance priority;
F05–F18 confirm the main finish direction. Guest rooms use timber and rugs,
simple queen / deluxe king four-poster / Grande king canopy beds, warm
medium-brown satin wood, framed green wallpaper, green swags and pale sheers,
cream-and-green bedding and warm off-white ceilings. Public floors, guest
bathrooms, fireplace coverage, guest bedside lamps and selective ornament are
also recorded in Final. East Wing images guide atmosphere and architecture only;
current guest rooms remain maintained.

Next review exact material/pattern samples, measured fit, fireplace positions,
artwork and bespoke/private/staff details. The application cards link confirmed
scope and retain their pending details. Preserve the shared kit approach and
profile a representative guest room and corridor before broad application;
numeric budgets and target-hardware certification remain unresolved. Current
C08 interiors, E14 opening interfaces, R05 context and permanent standards
govern fit. All 84 references and SG01/SG02 history remain available.

## Previous exterior · E13 · 30 September 2026

Open [Exterior update](archive/revisions_2026-10-04/exterior-e13-review.html) for the C08 courtyard/window/side-door changes on the detailed E12 exterior. Two mirrored 14 × 12 m courts, 152 revised Gothic windows and four unscaled approved double side doors are installed. The central entrance and lake architecture are preserved; R03 is embedded and hidden for the next roof revision. Read the [E13 review](review-media/exterior-e13/Review.md) and [permanent standards](../../knowledge/hotel-eden-permanent-standards.md). Saved geometry/source checks pass. C08 remains the interior study; E13 adds no interior or engine content. Final materials, production export and main-roof redesign remain separate.

## Current layout and permanent standards · 30 September 2026

Start layout work from [C08](courtyard-study.html) and read [Hotel Eden permanent standards](../../knowledge/hotel-eden-permanent-standards.md). Singles are 1.20 × 2.40 m; doubles are 2.40 × 2.40 m. Existing front/rear doors are bespoke. Only guest bathrooms use the regular/deluxe modules; Grande remains bespoke. Preserve the approved MK02_005 appearance and C01–C07 archives.

C08 standardizes all 102 narrow apertures to 1.80 m and centres 111 doors. The side window row formerly Y10.40 moves to Y10.00 on both sides/all floors to retain a 0.40 m pier; other centres/heights/sills remain. Interior returns preserve 30.50 m² in regular rooms 204/210/304. C07 enlarged rooms, deluxe bathrooms and open 2 m cross-passages remain. See [C08 review](review-media/courtyard-c08/Review.md) and [project record](../../knowledge/hotel-eden-c08-windows-doors.md). E13 applies the exterior changes separately; main-roof redesign and engine interaction remain later work.

## Hotel Eden design handoff

Start with the **Approved design reference** tab and `D:\AI_Modelling\hotel_eden\approved\README.md`. Do not redesign the approved MK02_005 doors. Pending work is production preparation and dimensional fit decisions, not another visual iteration. Historical modular files are archived under `archive/modular_history_2026-09-28`; use its relocation manifest for old source paths. No new implementation task is implied by this cleanup. The separate game-planning context below is retained.

## Starting point

- Local repository: `projects/whispers`
- Branch: `main`
- Checkout: sparse partial clone at `5b79d95` (project configuration, plugins, and documentation are ready; large game assets download when needed)
- Current GitHub roadmap: [#66: Eden Estate arrival and hotel access slice](https://github.com/cansub1974/Whispers/issues/66)
- Issue state: `needs-info`, `ready-for-human`

## First task

Resolve the arrival-and-access direction before creating implementation work. Define:

1. the player’s arrival point and first visual impression;
2. the initial hotel task and the NPC who frames it;
3. the first locked or restricted space;
4. the early clue that makes the hotel feel strange.

## When implementation starts

Read `projects/whispers/AGENTS.md`, then the planning contract and relevant
feature documentation. Preserve the role boundary: plan and specify first;
give DeepSeek one bounded task with acceptance evidence; keep GitHub Issues as
the tracker.

## Last verified state

- Whispers repository cloned locally from `cansub1974/Whispers`.
- Workspace hub and editable notes are registered in Mr. Mak Workspace.
- No Unreal Editor or game content was opened or changed.
