---
name: modelpod
description: Creative studio workflow guide for the ModelPod MCP server (14 multimodal tools for photoreal images, image editing, 4K video, 480p Draft-to-1080p promotion, voiceover TTS/STT, talking avatars, saved characters, brand kits, and cross-conversation asset search). Use whenever the user asks to generate, edit, animate, narrate, or reuse visual/video/audio creative assets via ModelPod.
---

# ModelPod Creative Studio Skill

ModelPod connects AI assistants (Claude, ChatGPT, Cursor, Codex, OpenClaw) to 14 purpose-built multimodal studio tools backed by persistent **Assets**, **Characters**, and **Brand Kits**.

## Core Operating Rules (Always Follow)

1. **Always check Brand Kits & Characters first**:
   - Before generating brand visuals, ads, posters, or recurring-character videos, call `get_brand_kit` and/or `list_characters`.
   - Pass `brand_kit_id` and `character_ids` into `create_image` / `create_video` / `create_talking_avatar` so colors, typography mood, negative rules, reference images, and default voices stay consistent across every prompt.
2. **Estimate before high-cost video renders & prefer 480p Draft-first**:
   - Before calling `create_video` (especially `tier="cinema"` or `tier="long"`), `promote_video_draft`, or `create_talking_avatar`, call `estimate_credits` and confirm the cost fits the user's balance (`can_afford`).
   - For creative exploration or camera tests, call `estimate_credits(tool="create_video", tier="draft", duration=5)` and show the current price for a five-second 480p draft. If the user asks for a quote only, wait for approval before generating anything.
   - Once the user approves motion and composition, quote the upgrade separately and use `promote_video_draft(draft_job_id=...)` for the approved clip.
3. **Always poll async jobs to completion**:
   - `create_image`, `edit_image`, `create_video`, `promote_video_draft`, and `create_talking_avatar` return a `job_id` immediately so conversations never time out.
   - Loop `check_job(job_id=...)` (typically every 5–10 seconds for images, 10–15 seconds for video/avatars) until `status` is `completed` or `failed`.
   - On `completed`, present the rendered image/video preview and clearly note the saved `asset_id` so the user can reuse it later.
   - On `failed`, explain the reason; if `refunded` is `true`, reassure the user that credits were automatically refunded to their original buckets (`free` → `sub` → `paid`).
4. **Reuse past work across conversations**:
   - Whenever the user refers to a previous image, product shot, logo, or voiceover ("animate the coffee poster we made last week"), call `search_assets` by keyword, `type`, `tag`, or `since` to retrieve its `asset_id` instead of asking the user to re-upload.
5. **Respect ChatGPT zero-external-link compliance**:
   - When connected through `/mcp/chatgpt`, never output external redirect URLs, billing links, or raw external domain links; describe remaining credits, saved `asset_id` values, and next steps in plain text while displaying inline image previews.
6. **Public SFW catalog only**:
   - Never request restricted/NSFW/adult models or unsupported standalone BGM music models. Use `list_capabilities` whenever you need the exact live model catalog and credit pricing.

---

## Complete Reference: All 14 ModelPod MCP Tools

### A. Multimodal Generation & Editing (6 Tools)

| Tool | Purpose | Key Parameters & Best Practices |
|---|---|---|
| `create_image` | Generate photoreal images, posters, product shots, or native transparent RGBA stickers/icons. | `prompt`, optional `model` (any live Studio image `product_id` from `list_capabilities`, e.g. `nano-banana-3` default, `seedream-5.5`, `gpt-image-2.6-flare`, `qwen-image-3.0`), optional `variant` (`standard`/`lite`/`hd`), `aspect_ratio`, `n` (1–4), `transparent` (`true` for RGBA PNG), `brand_kit_id`, `character_ids`. |
| `edit_image` | Local retouching, background replacement, multi-image compositing, or layer decomposition. | `prompt`, `asset_id` (preferred for cross-chat reuse) or `image_urls`, `layer_decomposition=true` (routes to layer splitting), optional `model` (`seedream-5.5` default, `nano-banana-3`, etc.), optional `variant`. |
| `create_video` | Text-to-video, image-to-video, and multi-reference character-consistent video. | `prompt`, semantic `tier` (`fast`, `cinema`, `long`, `draft`) OR any live Studio video `product_id` (e.g. `seedance-2.6`, `kling-4.5-preview`, `veo3-1-lite`, `pixverse-v7`, `magi-2`, `happywan`); optional `variant` (`standard`/`saver`/`lite`), `resolution` (`480p`/`720p`/`1080p`/`4k`), `duration`, `aspect_ratio`, `asset_ids`, `character_ids`, `brand_kit_id`. Automatically chooses T2V / I2V / R2V from reference images. |
| `promote_video_draft` | Upgrade an approved 480p Kling 4.5 draft video to final 1080p render. | `draft_job_id` (from a completed `create_video(tier="draft")` job), `resolution` (`1080p` default). Always estimate credits first for long durations. |
| `generate_voiceover` | Multilingual voiceover synthesis (TTS) and speech-to-text subtitles (STT). | `mode`: `tts` (default) with `text`, `voice`, optional `character_id` (reuses character `default_voice`), `speed`, `response_format` (`mp3`/`wav`); or `stt` with `audio_asset_id` / `audio_url` and optional `language`. |
| `create_talking_avatar` | Generate 1080p/2K lip-synced UGC talking-head videos from a portrait + script or voiceover. | `character_id` or `portrait_asset_id`/`portrait_url` + either `script` (automatically chains TTS voiceover first) or `audio_asset_id`/`audio_url`; optional `model` (e.g. `heygen-avatar-6`, `heygen-avatar-6-turbo`, `minimax-h3-max`) and `variant`. |

### B. Transparent Pricing, Polling & Discovery (3 Tools)

| Tool | Purpose | Key Parameters & Best Practices |
|---|---|---|
| `estimate_credits` | Preview exact credits & USD equivalent before spending balance. | `tool`, optional `model` (`product_id` or concrete route), `variant`, `tier`, `duration`, `resolution`, `n`. Check `can_afford` and `available_credits` before expensive renders. |
| `check_job` | Poll async generation jobs and persist completed outputs to Assets. | `job_id`. Poll until `completed` or `failed`. Automatically saves `asset_id`s on success and refunds credits on upstream failures. |
| `list_capabilities` | Inspect live supported public Studio products, variants, resolution options, credit pricing, and current account plan summary. | Optional `category` filter (`image`, `image_edit`, `video`, `avatar`, `audio`, `audio_tts`, `audio_stt`, `talking_avatar`). Always call this to discover newly synced models. |

### C. Persistent Creative Memory Layer (5 Tools)

| Tool | Purpose | Key Parameters & Best Practices |
|---|---|---|
| `search_assets` | Recall past images, videos, and voiceovers across conversations. | Optional `query`, `type` (`image`/`video`/`audio`), `tag`, `since` (ISO-8601), `limit` (1–50). |
| `save_character` | Save a reusable character, mascot, or product card with up to 10 reference assets and a default voice. | `name`, `description`, `reference_asset_ids`, `default_voice`, optional `character_id` to update in place. |
| `list_characters` | List saved characters/products and current plan slot usage (`used_slots` / `max_slots`). | No required arguments. Call before generating character-consistent media. |
| `save_brand_kit` | Save brand HEX colors, typography mood, logo `asset_id`, style guidelines, negative rules, and default aspect ratio. | `name`, `colors`, `typography_style`, `logo_asset_id`, `style_guidelines`, `negative_rules`, `default_aspect_ratio`, `is_default`, optional `brand_kit_id` to update. |
| `get_brand_kit` | Fetch the default Brand Kit or a specific `brand_kit_id`. | Optional `brand_kit_id`. Call first before any on-brand creation. |

---

## Recommended Prompt Workflows

### 1. On-Brand E-Commerce Product Poster → Video Ad (Draft-First)
1. `get_brand_kit` + `list_characters` to load brand palette and product card.
2. `create_image(prompt=..., brand_kit_id=..., character_ids=...)` → `check_job` → capture `asset_id`.
3. `estimate_credits(tool="create_video", tier="draft", duration=5)`.
4. `create_video(prompt=..., tier="draft", asset_ids=[asset_id], brand_kit_id=...)` → `check_job` → review 480p preview with the user.
5. Once approved: `estimate_credits(tool="promote_video_draft", duration=5)` → `promote_video_draft(draft_job_id=...)` → `check_job`.

### 2. UGC Talking Avatar Ad in One Flow
1. `list_characters` (or `search_assets(type="image")` to locate the presenter portrait).
2. `estimate_credits(tool="create_talking_avatar", duration=10)`.
3. `create_talking_avatar(character_id=..., script="...")` → `check_job` until `completed`.
4. Optionally transcribe captions with `generate_voiceover(mode="stt", audio_asset_id=voiceover_asset_id)`.

### 3. Cross-Conversation Iteration & UI Assets
1. `search_assets(query="coffee cup", type="image")` to find the saved `asset_id`.
2. `edit_image(asset_id=..., prompt="Replace background with sunlit marble cafe")` or `create_image(prompt="Minimalist espresso icon", transparent=true)` for native transparent RGBA PNG assets.
3. `check_job` and return the new `asset_id`.
