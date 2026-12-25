---
name: transparent-ui-asset-pack
description: Generate native transparent RGBA PNG icons, stickers, isometric UI illustrations, and game sprites—plus multi-layer decomposition—directly inside Cursor, Claude Code, or Claude via ModelPod MCP tools.
---

# Transparent RGBA UI & Game Asset Pack

Use this skill whenever an indie developer, frontend engineer, game dev, or product designer needs production-ready transparent PNG icons, app illustrations, empty-state stickers, or editable decomposed layers without fighting white-background cutouts.

## Required Execution Pipeline

1. **Align art direction & palette first**
   - Call `get_brand_kit` so every generated asset inherits your product's exact HEX palette, stroke/surface finish, and negative rules (e.g., no harsh drop shadows or muddy text).
   - Define a shared style lock string (perspective, material, lighting, outline weight) to reuse across the whole icon/sticker pack.
2. **Generate native transparent RGBA PNGs**
   - Call `estimate_credits(tool="create_image", n=...)` when producing a multi-icon set.
   - Call `create_image(model="nano-banana-3", transparent=true, brand_kit_id=..., prompt=...)` to generate clean native RGBA PNGs directly—never generate on a white background and ask the user to manually mask it.
   - Poll `check_job` and collect all saved `asset_id` values.
3. **Optional layer decomposition for complex graphics**
   - When the user wants an existing hero illustration or composite poster split into editable foreground/midground/background elements for Figma, React animations, or parallax layers, call `edit_image(asset_id=..., model="seedream-5.5", layer_decomposition=true, prompt=...)` → `check_job`.
4. **Catalog for cross-session reuse**
   - Return every asset's `asset_id`, recommended usage (e.g., hero icon, empty-state graphic, sticker), and note that future sessions can retrieve the pack via `search_assets(type="image", query=...)`.

## Quality & Compliance Guardrails

- Always set `transparent=true` for standalone icons, badges, stickers, and game props.
- Keep centered padding (~15% margin) so icons never clip at image edges.
- Respect `/mcp/chatgpt` zero-external-link compliance.
