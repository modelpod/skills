---
name: consistent-character-series
description: Create multi-shot storyboards, episodic short dramas, mascots, or illustrated books where the exact same character stays consistent across every image and video scene using ModelPod Characters and Seedance 2.6.
---

# Consistent Character Story & Episodic Video

Use this skill whenever a creator, storyteller, or studio wants multiple scenes, camera angles, or video clips starring the exact same protagonist, mascot, or host without facial drift across shots.

## Required Execution Pipeline

1. **Establish or load the Character anchor**
   - Call `list_characters` first to check for an existing protagonist card.
   - If starting a new character, generate a clean neutral-lighting reference sheet or anchor portrait via `create_image(model="nano-banana-3", ...)` → `check_job`.
   - Once the user approves the character look, immediately call `save_character(name=..., description=..., reference_asset_ids=[anchor_asset_id], default_voice=...)` so the face, wardrobe, and voice persist across all future chats.
2. **Generate consistent scene keyframes**
   - Break the episode into 2–4 distinct beats (e.g., Establishing Shot, Action Beat, Emotional Close-Up).
   - Call `create_image(model="nano-banana-3", character_ids=[character_id], prompt=...)` for each beat, describing environment, pose, and lighting while letting the saved character anchor lock facial identity and outfit details.
   - Poll `check_job` and record each scene's `asset_id`.
3. **Animate selected scenes with multi-reference consistency**
   - Call `estimate_credits` first (compare `tier="draft"` on `kling-4.5-preview` vs `model="seedance-2.6"` for cinema multi-reference R2V).
   - Call `create_video(model="seedance-2.6", character_ids=[character_id], asset_ids=[scene_asset_id], prompt=...)` (or `tier="draft"` first when testing pacing) → `check_job`.
4. **Optional character voiceover**
   - Call `generate_voiceover(mode="tts", character_id=character_id, text=...)` so every episode reuses the exact same saved `default_voice`.

## Quality & Compliance Guardrails

- Always pass `character_ids` on every subsequent image and video call; never rely on text descriptions alone for recurring characters.
- Keep wardrobe and hairstyle cues aligned with the saved character description unless the story explicitly calls for a costume change.
- Respect `/mcp/chatgpt` zero-external-link compliance.
