# Godot 4 Sprite Sheet Starter (+ CC BY 4.0 Packs & 47-vs-16 Autotile Guide)

A runnable **Godot 4 (`4.3+`)** `AnimatedSprite2D` starter project bundled with free **CC BY 4.0** pixel art and illustrated character sprite packs, crisp nearest-neighbor pixel configuration, ready-to-use `SpriteFrames` (`.tres`) resources, and a standalone **Godot 4 47-tile blob vs 16-tile dual-grid autotile** engineering reference.

Created by **[SpriteAI.io](https://spriteai.io/free-sprite-sheets)** (independent from `sprite-ai.art` and `spriteai.art`).

---

## What's Inside

| Path | Contents | License |
| --- | --- | --- |
| `assets/sprites/pixel-wren/` | True pixel art character sheets (`walk` 8 frames @ `48×48`, `run` 6 frames @ `32×32`) | CC BY 4.0 |
| `assets/sprites/wren/` | Illustrated multi-motion hero (`idle`, `walk`, `run`, `jump`, `attack` @ `256×256`) | CC BY 4.0 |
| `assets/sprites/slime/` & `goblin/` | Enemy animation loops (`slime` hop 6 frames, `goblin` walk) | CC BY 4.0 |
| `resources/*.tres` | Pre-built Godot 4 `SpriteFrames` resources with animation names, FPS, and loop flags | MIT |
| `scenes/demo.tscn` & `scripts/character_demo.gd` | Playable scene to switch characters and motions live with keyboard controls | MIT |
| [`docs/godot-4-autotile-47-blob-vs-16-dual-grid.md`](docs/godot-4-autotile-47-blob-vs-16-dual-grid.md) | Godot 4 `TileMapLayer` / `TileSet` autotiling comparison: 47-tile blob bitmasks vs 16-tile dual-grid | CC BY 4.0 |

---

## Quick Start in Godot 4

1. Clone this repository or download the ZIP from [Releases](https://github.com/spriteai-org/godot-4-sprite-sheet-starter/releases/latest).
2. Open **Godot 4.3+** → **Import** → select `project.godot`.
3. Press **F5** to launch `scenes/demo.tscn` and cycle through characters and animations.

---

## Keeping Pixel Art Crisp in Godot 4 (No Blur / No Sub-Pixel Shimmer)

1. **Project Settings (already configured in `project.godot`):**
   - `Rendering → Textures → Canvas Textures → Default Texture Filter = Nearest`
   - `Rendering → 2D → Snap → Snap 2D Transforms to Pixel = On`
   - `Rendering → 2D → Snap → Snap 2D Vertices to Pixel = On`
2. **Explicit Per-Node Setup (GDScript):**

```gdscript
extends AnimatedSprite2D

func _ready() -> void:
    texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
    play("walk")
```

---

## Building Godot 4 Autotile Terrain (`TileMapLayer`)?

Read our standalone reference in [`docs/godot-4-autotile-47-blob-vs-16-dual-grid.md`](docs/godot-4-autotile-47-blob-vs-16-dual-grid.md) to choose between **47-tile blob terrains** (`Match Corners and Sides`) and **16-tile dual-grid systems**, including exact peering bit rules and Godot 4.3+ `TileMapLayer` setup notes. You can also generate seamless autotile sheets with Godot `.tres` metadata at **[spriteai.io/tileset-maker](https://spriteai.io/tileset-maker)**.

---

## FAQ

**Can I use the bundled CC BY 4.0 sprite sheets in commercial Godot 4 games?**  
Yes. All sample art in `assets/sprites/` is **CC BY 4.0** (attribution to SpriteAI.io), and all project code / `.tres` / `.tscn` files are **MIT**. For SpriteAI.io web-generated asset licensing details, see [spriteai.io/terms](https://spriteai.io/terms).

**How do I export Godot 4 `.tres` `SpriteFrames` from my own PNG sprite sheets?**  
Use our free browser slicer at [spriteai.io/sprite-sheet-slicer](https://spriteai.io/sprite-sheet-slicer) or our open-source offline [Chrome Sprite Sheet Inspector](https://github.com/spriteai-org/sprite-sheet-inspector) to slice and export `.tres` locally.

**What if my existing AI pixel sprites look blurry or have uneven pixel sizes ("mixels")?**  
Clean them first with our open-source MIT CLI [`pixel-art-grid-fixer`](https://github.com/spriteai-org/pixel-art-grid-fixer) before importing into Godot 4.

---

## Related Open-Source Repositories

- [Pixel Art Grid Fixer (Checkerboard Removal & Mixel Snap)](https://github.com/spriteai-org/pixel-art-grid-fixer)
- [RPG Maker MZ/MV Sprite Sheet Spec, Templates & Validator](https://github.com/spriteai-org/rpg-maker-mz-sprite-sheet-spec)
- [SpriteAI Unity Importer (`.unitypackage`)](https://github.com/spriteai-org/spriteai-unity-importer)
- [Offline Chrome Sprite Sheet Inspector](https://github.com/spriteai-org/sprite-sheet-inspector)
