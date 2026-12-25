---
name: brand-visual-identity-kit
description: Define and save a persistent ModelPod Brand Kit (HEX palette, typography mood, logo asset, negative rules) and generate a cohesive launch set of OG cards, social banners, and hero posters.
---

# Brand Kit & Launch Visual Pack

Use this skill whenever a founder, indie maker, or designer is launching a new product, rebranding, or setting up recurring marketing visuals so every future image and video automatically stays on-brand.

## Required Execution Pipeline

1. **Inspect or establish the persistent Brand Kit**
   - Call `get_brand_kit` to check existing brand settings.
   - Ask for (or propose) core identity inputs: primary/secondary HEX colors, typography mood (e.g., editorial serif + crisp sans), lighting/material aesthetic, negative rules (things to avoid), and default aspect ratio.
   - If the user needs a clean logo mark or emblem first, generate it via `create_image(transparent=true, model="nano-banana-3")` → `check_job` and capture `logo_asset_id`.
   - Call `save_brand_kit(name=..., colors=[...], typography_style=..., logo_asset_id=..., style_guidelines=..., negative_rules=..., default_aspect_ratio=..., is_default=true)` so the brand rules persist across every future chat.
2. **Quote the launch visual pack**
   - Call `estimate_credits(tool="create_image", n=3)` and confirm cost before rendering.
3. **Generate a cohesive 3-format launch kit**
   - **Open Graph / Link Preview Card (`16:9`)**: Clean editorial framing with generous safe space for product headline.
   - **Social Launch Poster (`4:5` or `1:1`)**: High-impact hero visual for X, LinkedIn, Instagram, or Xiaohongshu.
   - **Feature Highlight / Announcement Graphic (`16:9`)**: Matching visual language showcasing the product's core benefit.
   - Pass `brand_kit_id` on every `create_image(model="nano-banana-3", ...)` call and poll `check_job` until `completed`.
4. **Targeted refinement without starting over**
   - If the user wants layout, color balance, or element tweaks on any generated visual, call `edit_image(asset_id=..., model="seedream-5.5", prompt=...)` instead of regenerating from scratch.

## Quality & Compliance Guardrails

- Keep text minimal or leave clean negative space so founders can overlay razor-sharp HTML/Figma typography if desired.
- Always confirm `save_brand_kit` succeeded and return the saved `brand_kit_id` and all generated `asset_id`s.
- Respect `/mcp/chatgpt` zero-external-link compliance.
