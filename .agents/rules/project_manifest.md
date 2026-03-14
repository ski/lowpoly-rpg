---
trigger: always_on
---

# Low Poly Isometric RPG Project Manifest

## Tech Stack & Architecture
- **Engine:** Godot 4.6 (Stable)
- **Primary Language:** GDScript (Pythonic syntax, no C# unless requested)
- **Geometry:** 3D Isometric (Orthogonal camera, 45-degree Y-rotation, 30-degree X-rotation)
- **Visual Style:** Low Poly, flat-shaded, bright colors, minimal textures.

## Core Directives
- **Optimization First:** Always decimate meshes to keep poly counts under 1,000 tris for props and 2,500 for characters.
- **Node-Based Logic:** Use Godot's "Scene" system properly. Keep logic decoupled (e.g., Player input should be separate from Player animations).
- **Naming Conventions:** Use `snake_case` for files/folders and `PascalCase` for Node names.

## Agent Constraints
- Before creating a new script, check the `res://scripts/` folder to see if a utility exists.
- Always add brief docstrings to GDScript functions explaining the "why," not just the "what."
- When generating assets via Nano Banana Pro, save them to `res://assets/models/` in `.obj` format.

Whenever possible, use Scene-Unique Names for critical nodes like %Player or %InventoryUI so scripts can access them via get_node("%NodeName") regardless of their position in the tree.