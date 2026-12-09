# Godot 4 Autotile Guide: 47-Tile Blob vs 16-Tile Dual-Grid

A concise technical comparison for Godot 4 (`4.3+` `TileMapLayer` / `TileSet`) developers deciding between a **47-tile blob terrain** and a **16-tile dual-grid autotile** layout. Maintained by **[SpriteAI.io](https://spriteai.io/tileset-maker)**.

---

## Side-by-Side Comparison

| Dimension | 47-Tile Blob (`Match Corners and Sides`) | 16-Tile Dual-Grid (Half-Tile Offset Display Layer) |
| --- | --- | --- |
| **Unique tiles needed** | **47** (all valid 8-neighbor combinations where corners matter only if both adjacent sides match) | **16** (every 2×2 corner combination of filled/empty world cells) |
| **Godot 4 native support** | Built directly into `TileSet` **Terrain Sets** (`Match Corners and Sides`, bitmask mode 0) | Requires a simple dual-layer script (logic `TileMapLayer` + display `TileMapLayer` offset by `(-tile_size/2, -tile_size/2)`) |
| **Corner roundness & organic edges** | Sharp or moderately rounded corners; inner + outer corners explicitly authored | Naturally smooth, rounded, organic corners with far fewer hand-drawn tiles |
| **Collision alignment** | 1:1 aligned with painted world cells out of the box | Collision stays on the logic layer; visual tiles render half a tile offset |
| **Best fit** | Platformers, pixel dungeons, RPG walls/floors wanting zero custom runtime scripts | Cozy top-down RPGs, organic grass/water/dirt transitions, fast art iteration |

---

## Godot 4.3+ `TileMapLayer` Setup Checklist (47-Tile Blob)

1. Use `TileMapLayer` (replaces deprecated `TileMap` multi-layer nodes in Godot 4.3+).
2. Assign a `TileSet` with `Tile Size` matching your integer pixel tile size (`16×16`, `32×32`, or `48×48`).
3. Set `CanvasItem → Texture → Filter = Nearest` so tile seams never bleed.
4. Under **TileSet → Terrain Sets**, add a Terrain Set with **Mode = `Match Corners and Sides`**.
5. Paint the center bit plus the matching side/corner peering bits on all 47 tiles (leaving empty tiles unpainted).
6. Use the **Terrains** tab inside `TileMapLayer` to paint seamlessly in the editor, or call `set_cells_terrain_connect(cells, terrain_set, terrain_id)` in GDScript at runtime.

---

## Dual-Grid Quick Formula (16-Tile Layout)

For every display tile coordinate `(dx, dy)` shifted by `(-tile_size / 2, -tile_size / 2)`, sample the 4 surrounding world logic cells:

```gdscript
var mask: int = 0
if is_filled(dx, dy):         mask |= 1  # Top-Left
if is_filled(dx + 1, dy):     mask |= 2  # Top-Right
if is_filled(dx, dy + 1):     mask |= 4  # Bottom-Left
if is_filled(dx + 1, dy + 1): mask |= 8  # Bottom-Right
# Map mask (0..15) directly to your 4x4 (16-tile) atlas coordinates
```

---

## Generate Both 47-Tile Blob & 16-Tile Dual-Grid Sheets

[SpriteAI.io Tileset Maker](https://spriteai.io/tileset-maker) generates style-locked seamless terrain tilesets with both **47-tile blob** and **16-tile dual-grid** layouts plus Godot 4 `.tres` metadata in every export.
