---
name: product-listing-studio
description: Build a complete, visually consistent e-commerce SKU photo pack (hero shot, lifestyle scenes, detail close-ups, and promo poster) using ModelPod saved product cards, Brand Kits, and Seedream 5.5 / Nano Banana 3.
---

# E-Commerce Product Listing Photo Studio

Use this skill whenever an online seller needs a cohesive set of listing images for Amazon, Shopify, Etsy, or Xiaohongshu—keeping the product silhouette, color, and brand lighting 100% consistent across every angle and lifestyle backdrop.

## Required Execution Pipeline

1. **Lock product identity & brand rules**
   - Call `get_brand_kit` to apply brand colors, typography mood, and negative prompts.
   - Call `list_characters` to see if the SKU already has a saved product card. If the user uploads or generates a clean reference shot, offer to persist it with `save_character(name=..., reference_asset_ids=[...])` so future campaigns reuse the exact SKU.
2. **Quote the full image set upfront**
   - Call `estimate_credits(tool="edit_image", n=...)` or `estimate_credits(tool="create_image", n=...)` so the seller knows the exact credit cost of a 4-image listing pack before rendering.
3. **Generate the 4-shot commercial pack**
   - **Shot 1 (Clean Studio Hero)**: High-contrast commercial studio lighting with crisp product edges and clean framing.
   - **Shot 2 (Lifestyle In-Use Scene)**: Natural environment where the target customer actually uses the product.
   - **Shot 3 (Material / Texture Macro)**: Tight lighting highlighting craftsmanship, stitching, finish, or ingredients.
   - **Shot 4 (Promo / Comparison Banner)**: Editorial composition with intentional negative space for price callouts or feature badges.
   - Use `edit_image(model="seedream-5.5", asset_id=...)` when transforming an existing product photo, or `create_image(model="nano-banana-3", character_ids=[...], brand_kit_id=...)` for new concept variations.
4. **Poll, deliver & organize for reuse**
   - Poll `check_job` for every job until `completed`.
   - Summarize each output with its `asset_id` and suggest which hero shot is best suited for a follow-up `create_video(tier="draft")` animation.

## Quality & Compliance Guardrails

- Keep product proportions, colorway, and silhouette locked across all 4 images.
- Avoid cluttered backgrounds or fake micro-text on packaging.
- Respect `/mcp/chatgpt` zero-external-link compliance.
