# Godot 4 Sprite Sheet Starter with CC0 Packs and Autotile Guide

Run a **Godot 4.3+** `AnimatedSprite2D` demo with ready-to-use `SpriteFrames` resources and nearest-neighbor filtering. The four [SpriteAI.io starter packs](https://spriteai.io/free-sprite-sheets) included here are **CC0 1.0 Public Domain (zero attribution)**. You can modify the sprites and ship them in commercial games.

---

## What's Inside

| Path | Contents | License |
| --- | --- | --- |
| `assets/sprites/pixel-wren/` | True pixel art character sheets (`walk` 8 frames @ `48×48`, `run` 6 frames @ `32×32`) | CC0 1.0 |
| `assets/sprites/wren/` | Illustrated multi-motion hero (`idle`, `walk`, `run`, `jump`, `attack` @ `256×256`) | CC0 1.0 |
| `assets/sprites/slime/` & `assets/sprites/goblin/` | Enemy animation loops (`slime` hop 6 frames, `goblin` walk) | CC0 1.0 |
| `resources/*.tres` | Pre-built Godot 4 `SpriteFrames` resources with animation names, FPS, and loop flags | MIT |
| `scenes/demo.tscn` & `scripts/character_demo.gd` | Playable scene to switch characters and motions live with keyboard controls | MIT |
| [`docs/godot-4-autotile-47-blob-vs-16-dual-grid.md`](docs/godot-4-autotile-47-blob-vs-16-dual-grid.md) | Godot 4 `TileMapLayer` / `TileSet` autotiling comparison: 47-tile blob bitmasks vs 16-tile dual-grid | CC BY 4.0 |

---

## Quick Start in Godot 4

1. [Download the v1.0.1 project ZIP](https://github.com/spriteai-org/godot-4-sprite-sheet-starter/releases/download/v1.0.1/godot-4-sprite-sheet-starter-v1.0.1.zip) and extract it, or clone this repository.
2. Open **Godot 4.3+** → **Import** → select `project.godot`.
3. Press **F5** to launch `scenes/demo.tscn` and cycle through characters and animations.

> The v1.0.0 ZIP is kept for historical reference only. Use v1.0.1 for the current CC0 sprite licenses.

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

**Can I use the bundled sprite sheets in commercial Godot 4 games?**

Yes. The sprite sheets, individual frames and JSON timing data in `assets/sprites/` are free to use without attribution. Each pack includes a `LICENSE.txt`. The [autotile guide remains CC BY 4.0](LICENSE-ASSETS), and project code, `.tres` and `.tscn` files remain [MIT](LICENSE-CODE). See the [SpriteAI.io terms](https://spriteai.io/terms) for assets you generate yourself.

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
