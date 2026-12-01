# Lobby panelling in the desk walnut · LW01 · current master MS02 · 13 October 2026

The owner asked for the lobby wall panelling to use the reception desk's wood. The panelling has been changed in both
Unreal and Blender:
- **What changed:** 124 raised bays, 22 carved pillars and 22 fitted trims; the relief normals are kept.
- **Current master:** `D:/AI_Modelling/hotel_eden/working/master_MS02/Hotel_Eden_Master_MS02.blend`. MS01 is the
  previous master.
- **Records:** `D:/AI_Modelling/hotel_eden/working/lobby_wood_LW01/README.md` (scripts, restore, before/after views)
  and `knowledge/hotel-eden-lobby-wood-lw01.md`.
- **Waiting on:** the owner's look.

# Hotel Eden master Blender model · MS01 · 13 October 2026

The owner asked for one master Blender file with everything done so far. It is
`D:/AI_Modelling/hotel_eden/working/master_MS01/Hotel_Eden_Master_MS01.blend` (3.3 GB, all images packed).
It contains the lobby (through OC02 and UR03), the SH01 staff wing and the approved DR01 doors.
It is a checked, unchanged copy of the DR01 working hotel; see that folder's `README.md`.
Use it as the starting point for future hotel revisions (copy into `working/<revision>`).

# Current staff library — fifteen approvals / F72 / BK04

Owner approved FUR-050 on 13 October 2026. [Approved bookcase](approved-media/staff-bookcase-bk04/bookcase/Bookcase_Game.blend) · [editable source](approved-media/staff-bookcase-bk04/bookcase/Bookcase_Editable_Source.blend) · [approval receipt](approved-media/staff-bookcase-bk04/Approval.json) · [F72 showroom](approved-media/staff-bookcase-bk04/approval-qa/Hotel_Eden_Furnishings_F72_Staff_Approved.blend) · [current review](staff-furniture-sq01-review.html#SQ12). BK04 freezes the exact separate SQ12 bookcase and flush rear wall-fit arrangement. Desk FUR-065 remains approved SQ03; meshes, UVs, PBR and pivots are unchanged. Use independent actors with the manifest anchors. Fifteen staff families approved; WP01 white finish variants await separate review. Actual Unreal integration pending. Read knowledge/hotel-eden-staff-furniture-sq12.md; do not rerun historical publishers or edit approved files in place.

# Historical F70 — fourteen staff approvals; superseded bookcase placement

FUR-104 / MV04 vanity and FUR-103 / DT01 drafting table are owner-approved and frozen as isolated sources/game masters in approved-media/staff-vanity-mv04 and approved-media/staff-drafting-dt01. Fourteen staff families approved. [Current bookcase review](staff-furniture-sq01-review.html#SQ11) · [current desk/bookcase assembly](review-media/staff-furniture-sq11/SQ11_Desk_Fit_Assembly.blend) · [F70 showroom](review-media/staff-furniture-sq11/Hotel_Eden_Furnishings_F70_SQ11.blend). The unchanged bookcase has moved 100mm forward on the desk; its mount is (0,+0.110,+0.774)m, scale 1. One-third rear overhang is a maximum allowance, not a required overhang; this position is fully supported. BK03 placement awaits review. Read knowledge/hotel-eden-staff-furniture-sq11.md. Actual Unreal integration pending; prior source/UV/PBR and approvals preserved.

# Current vanity — MV04 / SQ10 / F69

[Current vanity review](staff-furniture-sq01-review.html#SQ10) · [MV04 game Blender](review-media/staff-furniture-sq10/SQ10_Game.blend) · [F69 showroom](review-media/staff-furniture-sq10/Hotel_Eden_Furnishings_F69_SQ10.blend). The solid side wings now connect through a curved cradle around the mirror bottom. Five drawer fronts have inward-sloping borders into 4mm recessed panels. Low mirror/boxes and working ±12° pivots retained. MV03 is superseded / Changes requested; its files stay intact. BK02 shelf, DT01 drafting table, WP01 finishes and twelve approved originals unchanged. Read knowledge/hotel-eden-staff-furniture-sq10.md. Actual Unreal setup pending.

# Current vanity — MV03 / SQ09 / F68

[Current vanity review](staff-furniture-sq01-review.html#SQ09) · [MV03 game Blender](review-media/staff-furniture-sq09/SQ09_Game.blend) · [F68 showroom](review-media/staff-furniture-sq09/Hotel_Eden_Furnishings_F68_SQ09.blend). Mirror lowered to 1.658m overall; raised box tops 0.900m. Separate solid supports and real side pivots; frame/glass tilt together ±12° on local X. MV02 is superseded / Changes requested. BK02 desk hutch remains SQ08; DT01, WP01 and twelve approved originals unchanged. Read knowledge/hotel-eden-staff-furniture-sq09.md. Actual Unreal setup pending.

# Current models — F67 / corrected MV02 and BK02

review-media/staff-furniture-sq08 contains corrected detailed cages, reduced game meshes, 2K rebakes, exports, and SQ08_Desk_Fit_Assembly.blend. F67 replaces only the rejected development vanity/bookcases. Desk mount socket is (0,+0.21,+0.774)m, scale 1; width 1.08m, height 1.20m above desk. Keep SQ07/WP01 drafting/white variants and all approved sources unchanged. Current corrected revisions are Ready for review.

# Current library — F66 / SQ07 / WP01 white variants

New source: review-media/staff-furniture-sq07/SQ07_Editable_Source.blend. New runtime: SQ07_Game.blend; white variant library: WP01_White_Variants.blend. Combined source/game, review scenes, source/runtime ZIPs and Asset_Manifest.json are alongside them. F66 preserves prior approved masters and stages ten new model/finish holders separately. DT01/MV01 are added families FUR-103/FUR-104; FUR-050 now has wide/narrow BK01 cases. White material variants keep original family approvals and receive separate review. No new approval is implied.

# Current library — F65 / twelve staff approvals

TP01 is frozen in approved-media/room-phone-tp01, with Approval.json and TP01_Approved_Game_Assets.zip. F65 stages the telephone in Approved and preserves all existing masters. Original reviewed files remain immutable; the approval cover supersedes their historical review wording. Actual Unreal integration pending.

# Current library — F64 / TP01

SQ06 lamps and writing props are frozen in approved-media/staff-furniture-sq06. The imported phone is in review-media/room-phone-tp01; TP01_Game.blend is the static runtime mesh, TP01_Imported_Original.blend preserves the imported 4K original, and TP01_Original_Sources.zip contains untouched downloads. TP01_Game_Assets.zip includes exports, 2K PBR and mandatory ATTRIBUTION.md. Actual Unreal integration pending. F64 preserves existing masters and stages the phone separately.

## SQ06 · Staff lamps, writing props and approvals · 11 October 2026

[Current review](staff-furniture-sq01-review.html) · [F63 showroom](review-media/staff-furniture-sq06/Hotel_Eden_Furnishings_F63_Approved_Staff_SQ06.blend) · [SQ06 asset pack](review-media/staff-furniture-sq06/SQ06_Game_Assets.zip). The corrected WR02 wardrobe, RD02 radiator and SR01 ivory rug are approved and frozen. New review candidates: exact DP01 lobby lamp at uniform 75% scale, a clear-glass oil lamp and plain paper/pencil set. New detailed cages, reduced meshes, UVs and Blender PBR bakes are retained; the DP01 reuse preserves original mesh, UVs and maps. The supplied phone is a preview-only CC BY candidate. Owner review of new props and actual Unreal validation remain pending.

## SQ05 · Staff wardrobe and radiator corrections · 11 October 2026

[Current staff review](staff-furniture-sq01-review.html) · [F62 showroom](review-media/staff-furniture-sq05/Hotel_Eden_Furnishings_F62_SQ03_Approved_SQ05.blend) · [updated asset pack](review-media/staff-furniture-sq05/SQ05_Game_Assets.zip). WR02 door fields now have a shallow 6 mm inset; RD02 pipes and floor collars end at the floor datum. Detailed sources, UVs and 2K Blender PBR bakes are updated. Source/runtime/fresh FBX/GLB measurements and wide/narrow workspace checks pass. The rug remains exact SQ04; five approved SQ03 furnishings and SC01 are preserved. Owner appearance review and actual Unreal validation remain pending.

## OC02 · Current owner furnishing layout · 10 October 2026

[Current owner change record](lobby-owner-changes-oc02.html) · [complete editable checkpoint](review-media/lobby-owner-changes-oc02/Owner_Furnishings_OC02.blend) · [exact hierarchy and placements](review-media/lobby-owner-changes-oc02/Current_Furnishing_Placements.json).

Owner removed the S03 settee, moved all four A03 chairs and the C03 table, shifted the reception rug, and rotated plus edited the fireplace rug's local mesh coordinates. Preserve child-object offsets, parent inverses and edited rug geometry; root-only reconstruction loses the actual arrangement. Current source is OC02. Previous LP02 images/exports/checks and the entries below are historical. Full saved copy reopens with all 10,708 object transforms and 10,196 mesh/UV/material-assignment records matching capture. Individual approvals unchanged; no new placement or Unreal validation claimed.

## LP02 · Fireplace lounge and owner furnishing changes · 10 October 2026

[Current fireplace lounge review](lobby-fireplace-lp02-review.html) · [complete editable hotel](review-media/lobby-fireplace-lp02/Hotel_Eden_LP02_Fireplace_and_Owner_Furnishings.blend) · [owner change audit](review-media/lobby-fireplace-lp02/Owner_Changes.md). Existing G01 fireplace and M02 mirror fitted in limestone, with seating/table/rug/floral urns/lanterns. Owner edits captured and all 10,148 existing meshes/materials/transforms preserved. Reopen, contact, clearance, both GLBs and 17 approved-model hashes pass. Individual approvals remain frozen; LP02 layout/palettes/stone await review. Static fire is appearance only; Unreal integration remains pending.

## LP01 · Lobby furnishings placed · 10 October 2026

[Current furnished lobby](lobby-placement-lp01-review.html) · [editable complete model](review-media/lobby-placement-lp01/Hotel_Eden_LP01_Furnished_Lobby.blend). 22 assemblies of approved game assets placed in QA02. Entire fireplace furnishing group excluded. Source approvals and 10,085 existing hotel meshes preserved. Reopened-file, contact, route, drawer and GLB checks pass. Artwork inserts and unbuilt signage remain pending; Unreal integration remains pending.

## QA02 · Lobby refinement · 10 October 2026

[Current review](lobby-quality-qa02-review.html) · [editable complete source](review-media/lobby-quality-qa02/Hotel_Eden_QA02_Refined_Complete.blend). QA02 implements the accepted lobby correction plan. Joinery 3,319,186 → 1,864,294 placed triangles (43.8% lower), smooth fitted iron terminals, exact W02 gallery/door finishes, continuous rear walnut fascia, fitted ivory north-glass termination, fuller gilt/curved textured ivy, cleaned stair stone and two exact redundant upright placements moved to history. Current complete source is review-media/lobby-quality-qa02/Hotel_Eden_QA02_Refined_Complete.blend. 9,514 other live meshes protected. Twenty export reimports, full 28-view inspection and shader/coverage checks recorded. Owner appearance approval, populated furniture checks and Unreal runtime validation remain pending.

## QA01 · Lobby audit and conservative repair · 10 October 2026

[Current quality report](lobby-quality-qa01-review.html) · [complete corrected hotel](review-media/lobby-quality-qa01/Hotel_Eden_QA01_Cleaned_Complete.blend). Repaired only two hidden marble strip ends; preserved UVs, sources and unrelated mesh geometry. GLB/FBX scope is the corrected marble. Packed image duplicates consolidated by exact bytes and matching image settings. Final modeling sign-off withheld: shared iron terminals, 3,154,614-triangle I10 layer and provisional gallery/door materials require work. Degenerate integral stone unchanged after failed normal-preservation trial. Appearance and actual Unreal runtime validation remain pending.

## I10 · lobby walls and pillars · 4 October 2026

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



[I10 review](interior-i10-review.html) now shows v003: sharper molding edges and defined carving, with measured 16-bit height, physical game relief and 4K normals on the two focal wood masters. [Current combined hotel](review-media/interior-i10/Hotel_Eden_Interior_I10_GS03_Complete.blend) preserves the latest GS03. [Game/source package](review-media/interior-i10/I10-Lobby-Game-and-Sources.zip) includes editable sources, UVs, maps and verified exports. Gallery railings remain deferred. Appearance approval and actual Unreal validation remain pending. [Rejected v002 history](archive/interior-i10-v002/review.html) · [v001 history](archive/interior-i10-v001/review.html).




## GS03 · signature staircase revision · 4 October 2026

[Review](grand-staircase-gs03-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs03/Hotel_Eden_GrandStair_GS03_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs03/GS03_Game_and_Source.zip). GS02 Changes requested. Reference-led volute cast newels, united marble/stone foot supports, continuous lower rails and 45 carpet rods. 548,541 LOD0 / 228,549 LOD1 triangles. Visual approval and actual Unreal verification pending.

## GS03 · signature staircase revision · 4 October 2026

[Review](grand-staircase-gs03-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs03/Hotel_Eden_GrandStair_GS03_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs03/GS03_Game_and_Source.zip). GS02 Changes requested. Reference-led volute cast newels, united marble/stone foot supports, continuous lower rails and 45 carpet rods. 554,709 LOD0 / 230,273 LOD1 triangles. Visual approval and actual Unreal verification pending.


## GS02 · staircase corrections · 4 October 2026

[Review](grand-staircase-gs02-review.html) · [complete fitted hotel](review-media/furnishings-staircase-gs02/Hotel_Eden_GrandStair_GS02_Complete.blend) · [source/game package](review-media/furnishings-staircase-gs02/GS02_Game_and_Source.zip). GS01 rejected; GS02 has bowed treads, rounded wool folds, cast gilt relief and dark iron scrolls. 438,490 LOD0 triangles / 167,824 LOD1. Visual approval and actual Unreal validation pending.


## Furnishings F44 / stair-side plant P03 approved / 4 October 2026

## GS01 · grand staircase replacement · 4 October 2026

[GS01 review](grand-staircase-gs01-review.html) and [complete fitted hotel](review-media/furnishings-staircase-gs01/Hotel_Eden_GrandStair_GS01_Complete.blend). Old fitted staircase replaced and gallery guards opened. Eden Stonework, marble, exact W02 and E01 maps; UV0/UV1, shared 2K ornament bake, 97,202 realized triangles. Local export and 53 fit rays pass, with 9,327 unrelated meshes preserved. Visual approval and actual Unreal validation pending. [Source/game package](review-media/furnishings-staircase-gs01/GS01_Game_and_Source.zip).

The owner approved FUR-024 P03. The [approved model and source package](approved-media/plant-p03/FUR-024_P03_Source_and_Game.zip), [approval receipt](approved-media/plant-p03/Approval.json) and [approved library entry](approved-furnishings.html#FUR-024) preserve the exact reviewed asset. Geometry and maps were not rebuilt for approval. Unreal validation and placement remain pending.

## Furnishings F42 / stair-side plant P03 for review / 4 October 2026

[P03 game/source package](review-media/furnishings-plant-p03/FUR-024_P03_Source_and_Game.zip) contains the editable Blender source, full FBX/GLB, two leaflet LOD FBXs, 1K leaf and ceramic maps, reference comparisons and checks. The game assembly has 48 fronds, 4,224 modeled leaflets, 38,464 triangles and five UV-mapped meshes. GLB round trip passed; no owner approval or Unreal runtime validation yet. [Review](plant-p03-review.html).

## Furnishings F29 / entrance runner E01 approved / 4 October 2026

The owner approved the E01 carpet design and 450-triangle baked game model. Exact files and a hash receipt are in [Approved Furnishings](approved-furnishings.html#FUR-018). Entrance placement, door swing and Unreal runtime checks remain open.

## Furnishings F28 / entrance runner E01 game candidate / 4 October 2026

The R02 shared lobby rug is approved and frozen. [Entrance runner E01](entrance-runner-e01-review.html) is a separate burgundy textile based on R12, with a 450-triangle game mesh, 2K baked maps, editable source and local export checks. E01 image and model await owner review; Unreal import and entrance fit are pending.

## Furnishings F26 / shared lobby rug R02 game candidate / 4 October 2026

R01 image and Carpet001 material are approved. [R02 model review](rug-r02-review.html) has the 450-triangle baked master, editable source, local checks and exports. Model approval, both room placements and Unreal validation remain pending.

## Furnishings F24 / shared lobby rug R01 image / 4 October 2026

## F25 · DP01 desk props approved

All four desk props are approved: lamp, call bell, quill/inkwell and closed ledger. The exact DP01 pack is frozen with an approval receipt and moved out of Development into [Approved Furnishings](approved-furnishings.html#FUR-015), newest first. The shared 2K atlas and 1K glow mask are preserved. Unreal integration and final desk placement remain pending.


## F24 · reception desk props DP01

[Review the four-prop pack](desk-props-dp01-review.html): blueprint-led lamp, bell, quill/inkwell and closed ledger, four independent meshes and one shared 2K PBR atlas. 1K emission mask. UVs and high-to-low bake completed; portable exports verified. Ready for owner review; Unreal integration pending. Updated texture policy: 1K small/distant, 2K close-up, 4K detailed important. Existing approvals preserved.


[Review the overhead rug image](rug-r01-review.html) before any PBR or 3D work. The same ivory and faded-burgundy carpet design is proposed beneath both fireplace seating and reception. R12 is the owner lobby reference. A carpet-specific CC0 PBR candidate is recorded for the later material pass; no maps have been applied. Nine furnishing families remain approved.

## Furnishings F23 / S04 sconce and C03 table approved / 4 October 2026

The owner approved the exact S04 wall sconce and C03 coffee table. Both are in [Approved Furnishings](approved-furnishings.html) with frozen files and SHA256 receipts. Nine furnishing families are approved. S01-S03 and C01-C02 remain Changes requested. Room placement, Unreal import and runtime testing are separate next steps.

# Whispers model library

## Chandelier CH03 approved / F20

The owner approved CH03 on 4 October 2026. It is frozen in [Approved Furnishings](approved-furnishings.html#FUR-013) with an exact-file receipt; seven furnishing families are approved. Prior CH01/CH02 remain Changes requested. Final hotel placement and actual Unreal testing remain pending.


## Furnishings F19 / chandelier CH03

[Review CH03](chandelier-ch03-review.html): aged honey glass, creamy bulb diffusion and restrained material wear, 512 main maps and 256 colored emission map. The established 512 budget remains; a new gameplay view checks the material correction. CH02 changes requested; CH03 awaits approval. Every requirement now records a provisional viewing-role budget. 4K requires a documented reason. Existing approved masters remain preserved.


## Furnishings F18 / chandelier CH02

[Review CH02](chandelier-ch02-review.html): amber orange-brown stained glass, reduced glow, 512 main maps and 256 glow mask. Gameplay-scale comparison selected 512 over 1K. CH01 changes requested; CH02 awaits approval. Every requirement now records a provisional viewing-role budget. 4K requires a documented reason. Existing approved masters remain preserved.


## Furnishings F17 / chandelier CH01

[Chandelier review](chandelier-ch01-review.html): Customuse source repaired and optimized, unique UVs and 4K bake. Ready for visual approval; actual Unreal validation and fit remain pending. Six approved families preserved. C03 unchanged. Extra tables, fire screen, tools and mantel clock removed.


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

## Reception desk D01 and showroom F02 · 3 October 2026

[Editable desk](review-media/furnishings-f02/Hotel_Eden_Reception_Desk_D01.blend) · [showroom F02](review-media/furnishings-f02/Hotel_Eden_Furnishings_F02.blend) · [source package](review-media/furnishings-f02/F02_Editable_Sources.zip) · [controls](furnishings/reception-d01/README.md).

Working models are in `D:/AI_Modelling/hotel_eden/working/furnishings_F02/model/`. FUR-001 D01 is a reference-led desk with six separate 440 mm sliding drawer assemblies, shelves and a central seated work surface. The 5-second Blender demonstration is saved on its control root. It is Ready for review; no approval or Unreal integration is implied. F02 instances it on the first showroom station while retaining all remaining empty stations. F01 and the hotel model remain preserved.

## Furnishings showroom · F01 · 3 October 2026

[Open the furnishings showroom](review-media/furnishings-f01/Hotel_Eden_Furnishings_F01.blend) or [editable sources](review-media/furnishings-f01/F01_Editable_Sources.zip). Working source: `D:/AI_Modelling/hotel_eden/working/furnishings_F01/model/Hotel_Eden_Furnishings_F01.blend`. This standalone metre-based scene contains 28 empty lobby display stations, six expansion zones, 93 empty master collections, neutral lighting and two cameras. It contains no approved furniture and does not replace the I09 hotel.

Use [Development & Approval](furnishings-development.html), [Approved Furnishings](approved-furnishings.html), and the [workflow guide](furnishings/README.md). The canonical register is `furnishings/register.json`; record exact revision approvals and keep display staging out of asset exports.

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

## Previous exterior · E13 · 30 September 2026

Open [Exterior update](archive/revisions_2026-10-04/exterior-e13-review.html) for the C08 courtyard/window/side-door changes on the detailed E12 exterior. Two mirrored 14 × 12 m courts, 152 revised Gothic windows and four unscaled approved double side doors are installed. The central entrance and lake architecture are preserved; R03 is embedded and hidden for the next roof revision. Read the [E13 review](review-media/exterior-e13/Review.md) and [permanent standards](../../knowledge/hotel-eden-permanent-standards.md). Saved geometry/source checks pass. C08 remains the interior study; E13 adds no interior or engine content. Final materials, production export and main-roof redesign remain separate.

The editable 3D asset library is available from this workspace at
[`projects/ai-modelling`](../../projects/ai-modelling/). It is a local Windows
junction to `D:\AI_Modelling`; both paths open the same files.

The library stays outside this repository so Blender sources, exports, Unreal
assets, previews, and intermediate files are not copied into the workspace Git
history. The link itself is ignored by Git and is available on this machine.

## Current library map

Latest interior/layout study: **C08**, with all 102 narrow apertures enlarged to 1.80 m and 111 door openings centred on usable wall spans. The mirrored Y10.00 row retains a pier; other window centres remain fixed and corresponding windows align across floors. Capacity remains 26 guest units, 12 staff bedrooms, 13 cribs and two caregiver beds. Read the [permanent door, bathroom and exterior standards](../../knowledge/hotel-eden-permanent-standards.md). Open [Courtyard and room study](courtyard-study.html), [editable C08 model](review-media/courtyard-c08/Hotel_Eden_C08.blend), or [C08 review](review-media/courtyard-c08/Review.md). [C07](archive/revisions_2026-10-04/courtyard-study-c07.html), [C06](archive/revisions_2026-10-04/courtyard-study-c06.html) and all earlier studies remain preserved alongside E12 and R03.

Latest roof review: **R07**, with south/lake and inward lower tower rows removed and closed in stone. Open [Roof update](roof-r07-review.html), [editable hotel](review-media/roof-r07/Hotel_Eden_Roof_R07.blend), [handed fitted towers](review-media/roof-r07/Gothic_Roof_Towers_R07_Fitted.blend), or [roof notes](review-media/roof-r07/Review.md). Authoritative work: `D:/AI_Modelling/hotel_eden/working/roof_R07`. R06 and earlier sources remain preserved; issued F02/R01 stays separate.

For approved Hotel Eden designs, start at `D:\AI_Modelling\hotel_eden\approved` or the **Approved design reference** tab. Door MK02_005 is approved for use; recessed pier v007 is accepted for now. Superseded modular work is archived under `hotel_eden/archive/modular_history_2026-09-28`, with verified relocation hashes. Historical paths in older notes are not active entrypoints.

| Area | Purpose | Useful contents |
| --- | --- | --- |
| `hotel_eden/current` | Accepted baseline of the Hotel Eden building | Drawings, geometry, model sources, schedules, views, and QA previews |
| `hotel_eden/approved` | Approved reusable design sources | Door MK02_005 and accepted recessed pier v007 |
| `hotel_eden/working` | Active Hotel Eden modelling iterations | Blender walkthrough, roof, window, and Unreal staging iterations |
| `hotel_eden/artistic` | Visual exploration | Rear-elevation studies and references |
| `hotel_eden/archive` | Superseded and preserved iterations | Earlier blockouts, exterior renders, plans, and maintenance backups |
| `room7` | Staff-bedroom model | Blender source, build/refinement scripts, and entrance/preview renders |
| `staff_quarters` | Connected staff-room modelling work | Blender sources, assembly manifests, layout reviews, and room previews |

## Working with an asset

1. Start in the appropriate `current` or `working` folder and read its local README or documentation before changing geometry.
2. Keep editable source files, exports, previews, and QA evidence together in that asset’s own folder.
3. Treat `current` as the accepted baseline. Use a named folder under `working` for an active revision, then promote it only after review.
4. Import or stage approved assets in the live Unreal project at `D:\Unreal Projects\Whispers`; use the Whispers MCP tools to inspect the editor state before changing assets there.
5. Record modelling decisions, review results, and the next handoff in the Whispers workspace notes or a GitHub Issue when implementation work begins.

## What I can do here

I can inspect and organize these files, open and revise Blender-oriented sources when the required toolchain is available, prepare FBX/Unreal import handoffs, generate previews and inventories, and connect approved assets to the running Whispers project. I will keep large working assets local unless you explicitly ask to add selected deliverables to a repository.
## Furnishings F30 / gilded mirror M01 review / 4 October 2026

The owner removed active FUR-016 and FUR-019 requirements. [FUR-020 mirror M01](mirror-m01-review.html) is the current review candidate: 2,720-triangle shaped source, 580-triangle UV game mesh, separately authored ornament height and normal maps, and baked gilded PBR. [Package](review-media/furnishings-mirror-m01/Mirror_M01_Game_and_Source.zip) includes source, FBX/GLB, maps and validation. The reflective pane needs the hotel's Unreal reflection and placement check; M01 has no owner approval yet.
## Furnishings F32 / scanned gilt mirror M02 / 4 October 2026

M01's procedural relief was rejected. [M02 review](mirror-m02-review.html) uses the CC0 Poly Haven Fancy Picture Frame 01 scan and its original 4K gilded color, roughness and tangent normal maps for detailed beads and carved molding. The adapted portrait game mirror has 938 triangles. [Source and game package](review-media/furnishings-mirror-m02/Mirror_M02_Game_and_Source.zip) and FBX/GLB round-trip checks are preserved. No owner approval, hotel reflection or fireplace placement is implied.
## Furnishings F34 / mirror M02 approved / 4 October 2026

The owner approved M02: “The mirror is approved.” The exact model, scanned maps, original CC0 source and FBX/GLB exports are frozen in [Approved Furnishings](approved-furnishings.html#FUR-020), with [SHA256 hashes](approved-media/mirror-m02/Approval.json). M01 remains rejected. Fireplace mounting, Unreal reflection and runtime checks remain open.
## FUR-024 · fern and planter P01 review candidate · 4 October 2026

[P01 review](plant-p01-review.html) · [editable Blender and exports](review-media/furnishings-plant-p01/FUR-024_P01_Source_and_Game.zip) · [technical checks](review-media/furnishings-plant-p01/Build_Checks.json) · [source and Unreal notes](furnishings/plant_p01/README.md). CC0 Poly Haven fern foliage is adapted to the owner's tall stair-side silhouette with custom stems and a ceramic planter. The game candidate has 6,740 triangles and shared 2K foliage textures; the ceramic profile normal is baked from a separate source mesh. Owner approval and actual Unreal integration are pending.
## FUR-024 · P02 reference-checked plant · 4 October 2026

[Side-by-side review](plant-p02-review.html) · [editable source and game package](review-media/furnishings-plant-p02/FUR-024_P02_Source_and_Game.zip) · [checks](review-media/furnishings-plant-p02/Build_Checks.json) · [Unreal and LOD notes](furnishings/plant_p02/README.md). P02 replaces the rejected P01 fern clump with 38 individually curved fronds, fine opaque leaflets and a smaller planter. Five UV-mapped game meshes and 31,024 triangles passed GLB round trip. Leaflet LODs reduce the assembled geometry to 20,992 and 15,976 triangles. The owner comparison is visible before approval; Unreal import and performance remain pending.

## SG01 · Backlit Eden glass ceiling · 10 October 2026

[Review](ceiling-sg01-review.html). Installed in live Blender by appending the fitted ceiling, preserving current hotel state. Three painted art-glass bays, north-end artwork, gilded botanical ribs, selective ivy and warm backlight proxies. LODs: 221,831 / 123,568 / 74,896 triangles. Separate 928,016-triangle sources and selected-to-active carving bake; six actual export reimports pass. Current file: review-media/ceiling-sg01/Hotel_Eden_SG01_Live_Complete.blend. Reference interpretations, native texture resolution and Unreal handoff are recorded. Owner appearance approval and Unreal validation pending.

## SG01 · Entrance fit revision 2 · 10 October 2026

[Current review](ceiling-sg01-review.html). The rejected entrance edge now follows the retained I07 splayed wall boundary. Continuous beveled bronze/gilt collar, rounded cheek/arch junctions, fitted rail ends and cropped glass replace the floating straight termination. Current live file and all three LOD exports updated; source, normal bake and original history preserved. Actual saved live file reopens, six export round trips and all 9,815 protected hotel mesh hashes pass. LODs: 268,987 / 155,336 / 90,252 triangles; 12 sections / 11 materials. Owner appearance review and Unreal validation remain pending.
