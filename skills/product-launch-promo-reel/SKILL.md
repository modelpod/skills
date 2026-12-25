---
name: product-launch-promo-reel
description: Turn a SaaS/App hero poster or screenshot into a sleek 5s–15s launch teaser video with studio staging, 480p Draft-to-1080p motion validation, and crisp founder-style voiceover via ModelPod MCP tools.
---

# Product Launch Promo Reel (App & SaaS)

Use this skill whenever an indie developer, startup founder, or design team is preparing a Product Hunt, X, or App Store launch day video and wants cinematic motion plus narration without touching After Effects.

## Required Execution Pipeline

1. **Load Brand Kit & locate existing launch visuals**
   - Call `get_brand_kit` to lock brand colors and aesthetic.
   - Call `search_assets(type="image")` to reuse any hero artwork or OG visual already created in previous sessions.
2. **Stage a clean motion-ready keyframe**
   - If starting from a raw UI screenshot or rough visual, call `edit_image(model="seedream-5.5", brand_kit_id=..., prompt=...)` to place the interface onto a sleek hardware frame or editorial backdrop with crisp lighting and zero warped UI chrome.
   - Or generate an atmospheric brand keyframe via `create_image(model="nano-banana-3", brand_kit_id=...)` → `check_job`.
3. **Draft-first camera choreography → 1080p promotion**
   - Call `estimate_credits(tool="create_video", tier="draft", duration=5)` and quote the draft first.
   - Call `create_video(tier="draft", asset_ids=[keyframe_asset_id], brand_kit_id=..., aspect_ratio="16:9", prompt=...)` → `check_job`.
   - Once the user approves the motion pacing, quote and run `promote_video_draft(draft_job_id=...)` (or `create_video(model="seedance-2.6", ...)` if flagship cinema quality is requested).
4. **Add punchy launch narration**
   - Draft a crisp 10–15 second founder-style script (Problem → Product Reveal → CTA) and synthesize via `generate_voiceover(mode="tts", text=..., model="gpt-4o-mini-tts")`.
   - Return the final video `asset_id`, audio `asset_id`, and clean script text.

## Quality & Compliance Guardrails

- Keep camera movements subtle and deliberate (slow dolly, gentle parallax, light sweep) so software UI stays crisp and readable.
- Always quote credits before video rendering and pause for approval before 1080p upgrades.
- Respect `/mcp/chatgpt` zero-external-link compliance.
