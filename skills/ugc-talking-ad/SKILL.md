---
name: ugc-talking-ad
description: Produce 1080p lip-synced UGC talking-avatar spokesperson ads with a persistent presenter Character, natural voiceover, and auto-transcribed subtitles via ModelPod MCP tools.
---

# UGC Talking Avatar Spokesperson Ad

Use this skill whenever a growth marketer, e-commerce brand, or creator wants a direct-to-camera UGC spokesperson video (product hook, testimonial, founder update, or multilingual localization) with accurate lip-sync and ready-to-paste captions.

## Required Execution Pipeline

1. **Select or create a recurring spokesperson Character**
   - Call `list_characters` to check for an existing brand presenter (with saved portrait `reference_asset_ids` and `default_voice`).
   - If none exists, either locate an existing portrait via `search_assets(type="image")` or generate a clean, well-lit, front-facing upper-body portrait via `create_image(model="nano-banana-3", brand_kit_id=...)` → `check_job`, then save it with `save_character(name=..., reference_asset_ids=[portrait_id], default_voice=...)`.
2. **Write a tight UGC hook script before rendering**
   - Structure the script as **Hook (0–3s) → Proof / Demo Benefit (3–10s) → Clear CTA (10–15s)**.
   - Confirm exact word count and target duration (typically 10–15 seconds = 25–38 spoken words) before quoting.
3. **Quote credits & generate the talking avatar**
   - Call `estimate_credits(tool="create_talking_avatar", duration=...)` and confirm `can_afford` with the user.
   - Call `create_talking_avatar(character_id=..., script=..., model="heygen-avatar-6")` (ModelPod automatically chains TTS voiceover and lip-synced 1080p/2K rendering).
   - Poll `check_job` until `completed` and return both the final video `asset_id` and underlying voiceover `asset_id`.
4. **Generate verified captions (STT)**
   - Call `generate_voiceover(mode="stt", audio_asset_id=voiceover_asset_id)` to extract clean subtitle text aligned to the spoken track for immediate editing or social posting.

## Quality & Compliance Guardrails

- Portraits must be front-facing, evenly lit, unobstructed around the mouth, and commercial-safe SFW.
- Never generate a spokesperson resembling a real celebrity or unauthorized real person.
- Always quote `create_talking_avatar` before triggering the job.
- Respect `/mcp/chatgpt` zero-external-link compliance.
