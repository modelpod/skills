# ModelPod Official Skills (`github.com/modelpod/skills`)

Official agent skills catalog for **ModelPod** — scenario-driven multimodal workflows for AI images, 4K videos, 480p Draft-to-1080p renders, talking avatars, and voiceovers with saved Characters and Brand Kits directly inside Claude, ChatGPT, Cursor, Claude Code, Codex, and OpenClaw.

- **Skills Marketplace**: `https://www.modelpod.ai/skills`
- **General MCP Endpoint (OAuth 2.1 PKCE / API Key)**: `https://app.modelpod.ai/mcp`
- **ChatGPT Compliant MCP Endpoint (Zero External Links)**: `https://app.modelpod.ai/mcp/chatgpt`

---

## One-Line Installation

Install all 10 official skills (or pick interactively):

```bash
npx skills add modelpod/skills
```

Install a specific skill directly:

```bash
npx skills add modelpod/skills --skill ecommerce-product-video-ad
```

> **Prerequisite**: Connect the ModelPod MCP server (`https://app.modelpod.ai/mcp`) in your AI client so the assistant has access to all 14 ModelPod tools. Setup guides: `https://www.modelpod.ai/connect`

### Claude Web / Desktop (`.zip` upload)

Download any individual `.zip` from `https://www.modelpod.ai/skills` (or the core bundle `https://www.modelpod.ai/modelpod-skill.zip`) and upload it in **Claude → Settings → Capabilities / Skills**.

---

## Included Official Skills (10)

### E-Commerce & DTC Sellers
- `ecommerce-product-video-ad` — Product Photo to Video Ad (Brand Kit → Edit → 480p Draft → 1080p Promote → Voiceover)
- `product-listing-studio` — Product Listing Photo Studio (Saved SKU card + 4-shot gallery)
- `ugc-talking-ad` — UGC Talking Avatar Ad (Character + HeyGen Avatar 6 + Whisper STT captions)

### Short-Form Video Creators
- `consistent-character-series` — Consistent Character Series (Characters + multi-scene keyframes + Seedance 2.6 R2V)
- `draft-to-cinema-reel` — 480p Draft to 1080p Reel (Kling 4.5 480p Draft → `promote_video_draft`)
- `multilingual-voiceover-storyboard` — Multilingual Storyboard & Voiceover (PixVerse V7 + TTS + STT)

### Indie Developers & Designers
- `transparent-ui-asset-pack` — Transparent UI & Game Asset Pack (Native RGBA PNG + layer decomposition)
- `brand-visual-identity-kit` — Brand Kit & Launch Visual Pack (`save_brand_kit` + cohesive OG/launch posters)
- `product-launch-promo-reel` — App & SaaS Launch Promo Reel (Staging + 480p Draft + 1080p + narration)

### Core Foundation
- `modelpod` — ModelPod Creative Studio Core (all 14 MCP tools reference & operating rules)

---

## License

MIT
