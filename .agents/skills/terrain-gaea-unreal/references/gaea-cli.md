# Gaea 2 from the command line

Installed at `C:\Program Files\QuadSpinner\Gaea 2` (2.3.1, full edition). The Community edition refuses builds
above 1K; at 2K a refused build hangs.

## `.terrain` files

They are Newtonsoft JSON with `$id`/`$ref` reference preservation, so every object needs a unique `$id`, and a
port's `Parent` is `{"$ref": <node $id>}`. Copy the structure from any file in `Examples\`. The layout:

- **Terrain:** `Assets.$values[0].Terrain`, which holds `Nodes`, `Width` (metres), `Height` (vertical metres) and
  `Ratio = Height / Width`.
- **Node:** `"$type": "QuadSpinner.Gaea.Nodes.<Kind>, Gaea.Nodes"`, plus `Id`, `Name`, `Position` and `Ports`.
- **Connections:** they live on the input port as `Record {From, To, FromPort, ToPort, IsValid}`.
- **Export:** set `SaveDefinition {Node, Filename, Format: "PNG16", IsEnabled}` on a node. Swarm writes
  `<Filename>_Out.png`.
- **BuildDefinition:** `OrganizeFiles` accepts `NodeSubFolder`. An invalid enum makes the file "corrupt"; decode the
  gzipped base64 `ERR` line in `%APPDATA%\QuadSpinner\Gaea\2.0\Logs\*-SWARM.txt` to read the real exception.
- **Property names and enums:** read them by reflection. Load `Gaea.Nodes.dll` in PowerShell with an
  AssemblyResolve handler pointing at the install folder, then list each type's writable properties and enum names.
  Examples:
  - Combine Mode: Blend, Add, Max, Min, Multiply and others.
  - Erosion2: Duration, Downcutting, ErosionScale, Shape and others.
  - Export Format: PNG16, EXR, TIFF16 and others.
- **Scale:** the Perlin node's `Scale` does not give metre-scale detail (0.02 still produced features of hundreds
  of metres). Use it for large-scale variation only.

## Building with Swarm

- **Start command:** run `Gaea.Swarm.exe` through `Start-Process -WindowStyle Minimized -Wait -PassThru`. A direct
  call from the agent shell crashes with "The handle is invalid".
- **Arguments:** `--Filename <file.terrain> --buildpath <dir> --resolution <N> --silent --ignorecache`.
- **Time:** a 4K graph with Erosion2 builds in about 15 s on this machine.
- **Erosion2 warning:** "Erosion2 is old. Attempting to migrate" is harmless.
- **Checking a build:** read the PNG16 output back, decode it with the terrain Height, and check its range, clipping
  and the build sites before you look at it.
