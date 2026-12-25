---
name: draft-to-cinema-reel
description: Cut AI video iteration cost by ~60% using ModelPod's 480p Kling 4.5 Draft-first workflow and one-click promote_video_draft upgrade to final 1080p.
---

# 480p Draft-to-1080p Cinema Video Workflow

Use this skill whenever a creator wants to experiment with camera choreography, lighting transitions, or B-roll shots for YouTube Shorts, Reels, or film moodboards without burning full-HD credits on rejected takes.

## Required Execution Pipeline

1. **Compare Draft vs Final costs transparently**
   - Call `estimate_credits(tool="create_video", tier="draft", duration=5)` and `estimate_credits(tool="promote_video_draft", duration=5)`.
   - Show the user both numbers side by side so they see the exact savings of iterating at 480p first.
2. **Generate fast 480p motion drafts**
   - If the user has an existing reference image or `asset_id` (find via `search_assets` if needed), pass `asset_ids=[...]` for image-to-video precision; otherwise run text-to-video.
   - Call `create_video(tier="draft", prompt=..., duration=5, aspect_ratio=...)` (routes to `kling-4.5-preview` 480p draft).
   - Poll `check_job` until `completed`, display the preview, and record the `draft_job_id`.
3. **Iterate cheaply until motion is nailed**
   - Ask the user whether camera speed, framing, and subject physics look right.
   - If adjustments are needed, refine the camera/motion prompt and run another 480p draft instead of paying 1080p pricing prematurely.
4. **Promote only the winning take to 1080p**
   - Once the user explicitly approves a `draft_job_id`, call `promote_video_draft(draft_job_id=..., resolution="1080p")` → `check_job`.
   - Deliver the final 1080p clip and its permanent `asset_id`.

## Quality & Compliance Guardrails

- Always use explicit camera language in video prompts (lens movement, subject speed, lighting direction) so fewer draft takes are needed.
- Never call `promote_video_draft` on an unapproved draft or without confirming the upgrade quote.
- Respect `/mcp/chatgpt` zero-external-link compliance.
