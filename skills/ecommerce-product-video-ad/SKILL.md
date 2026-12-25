---
name: ecommerce-product-video-ad
description: Turn a product photo or SKU brief into an on-brand e-commerce hero visual, 480p draft video motion test, approved 1080p final video ad, and studio voiceover using ModelPod MCP tools.
---

# E-Commerce Product Photo to Video Ad

Use this skill whenever an e-commerce seller, DTC brand, or marketer wants to turn a product photo or product brief into a high-converting short video ad (TikTok, Instagram Reels, Amazon, Shopify, or Xiaohongshu) without wasting credits on blind full-HD retries.

## Required Execution Pipeline

1. **Load brand & product memory first**
   - Call `get_brand_kit` to retrieve brand HEX palette, typography mood, logo `asset_id`, and negative rules.
   - Call `list_characters` (or `search_assets(type="image")`) to check whether the product card or previous SKU shots are already saved.
2. **Stage a clean hero keyframe before animating**
   - If the user provides an existing product `asset_id` or URL, call `edit_image(model="seedream-5.5", ...)` to place the exact product into an elevated commercial scene (consistent lighting, clean negative space for ad overlays, zero distorted text or logos).
   - If starting from scratch, call `create_image(model="nano-banana-3", brand_kit_id=..., character_ids=...)`.
   - Always poll `check_job` until `completed` and confirm the hero `asset_id` with the user.
3. **Quote and validate motion at 480p Draft first (save ~60% on retries)**
   - Call `estimate_credits(tool="create_video", tier="draft", duration=5)` and report the exact quote and `can_afford` status.
   - Generate a 5-second motion test via `create_video(tier="draft", asset_ids=[hero_asset_id], brand_kit_id=..., aspect_ratio=...)` (`kling-4.5-preview` draft route).
   - Poll `check_job` and show the 480p preview so the user can approve camera movement, lighting, and product geometry.
4. **Upgrade approved take to 1080p & add voiceover**
   - Only after the user approves the draft, call `estimate_credits(tool="promote_video_draft", duration=5)` and then `promote_video_draft(draft_job_id=...)` → `check_job`.
   - If the user wants narration, call `generate_voiceover(mode="tts", text=..., model="gpt-4o-mini-tts")` matching the ad pacing (~22–28 words for a 10-second spot) and return both the final video `asset_id` and audio `asset_id`.

## Quality & Compliance Guardrails

- Never fabricate unreadable product label text; keep packaging clean and faithful to the reference image.
- Never run `promote_video_draft` or `tier="cinema"` without quoting credits first and getting approval if the user asked for a quote or budget cap.
- On `/mcp/chatgpt`, never output external redirect URLs; return inline previews, saved `asset_id`s, and plain-text next steps.
