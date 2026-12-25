---
name: multilingual-voiceover-storyboard
description: Produce narrated short-form storyboards with synchronized native-audio video (PixVerse V7), multilingual studio TTS voiceovers, and Whisper STT subtitle transcripts via ModelPod MCP tools.
---

# Multilingual Voiceover & Storyboard Reel

Use this skill whenever a creator, educator, or media team wants to turn an outline into a narrated short video (15s–60s) with clean visual beats, multilingual studio voiceovers (English, Chinese, Japanese, Spanish, etc.), and verified subtitle transcripts.

## Required Execution Pipeline

1. **Plan beat sheet & script timing first**
   - Split the story into concise visual beats (5s–15s per clip) and write tight spoken narration (~2.3–2.6 words/second in English, ~4 characters/second in Chinese).
   - Call `get_brand_kit` and `list_characters` if the channel has an established visual style or narrator voice.
2. **Quote video + audio bundle before generating**
   - Call `estimate_credits` for the chosen video model (`model="pixverse-v7"` for native synchronized sound effects/ambience, or `tier="fast"` on `minimax-h3` for budget-friendly social cuts) AND `estimate_credits(tool="generate_voiceover")`.
   - Present the total credit estimate and confirm approval.
3. **Generate visual clips & multilingual voiceovers**
   - Call `create_video` for the approved beats (passing `asset_ids` if animating an existing hero poster) → `check_job` until `completed`.
   - Call `generate_voiceover(mode="tts", text=..., model="gpt-4o-mini-tts", character_id=...)` for each requested language (e.g., English master + Chinese/Japanese localized dubs).
4. **Transcribe verified subtitles (STT)**
   - Call `generate_voiceover(mode="stt", audio_asset_id=...)` on the generated audio track so the creator gets clean, verified caption copy ready for CapCut, Premiere, or YouTube Shorts.

## Quality & Compliance Guardrails

- Do not promise standalone background-music-only (BGM) song generation; focus on TTS voiceovers, STT subtitles, and video models with native synchronized audio like `pixverse-v7`.
- Return every video `asset_id`, audio `asset_id`, and transcript neatly grouped by language.
- Respect `/mcp/chatgpt` zero-external-link compliance.
