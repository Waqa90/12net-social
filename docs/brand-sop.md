# SOP — Keeping Every 12Net Post On-Brand

| | |
|---|---|
| **SOP ID** | SOCIAL-01 |
| **Version** | 1 |
| **Owner** | Waqa (12Net Solution) |
| **Applies to** | Every graphic, caption and post for the Facebook Page, LinkedIn Page and Nadi Community group, whether Waqa or Claude makes it |
| **Standard** | [brand/brand-guide.md](../brand/brand-guide.md). It mirrors the locked palette on the Notion *Brand kit page* |

## Purpose

Every 12Net post should look and sound like it came from the same professional business.
When posts are consistent, people trust them, and trust is what wins CCTV and IT jobs.

## 1. Before making anything

1. Open `brand/brand-guide.md` and `brand/tokens.json`. Use those values. Don't use colours from memory.
2. Check the Notion *Brand kit page* hasn't changed (for example, the gold → brown header switch).
   If it has, update the brand guide **first** and log it in the change log below.
3. Pick the content pillar: proof of work, tip, offer, or story.
4. Create the post folder: `./scripts/new-post.sh <slug>`.

## 2. Building the graphic

Default layout for a 1080 × 1080 post:

```
┌──────────────────────────────┐
│  GOLD #F59E0B header band    │  ← short ALL-CAPS headline or tag, Espresso Brown text
├──────────────────────────────┤
│                              │
│  CREAM #F4EEE3 body          │  ← photo, headline, service chips
│  Ink #2E2318 text            │
│                              │
├──────────────────────────────┤
│  ESPRESSO #332519 footer     │  ← white logo + 📞 +679 846 3328 · www.12netsolution.com
└──────────────────────────────┘
```

Start from `templates/images/post-frame-1080.png`, which already has the bands, logo and contact line.

- **Colours:** only the five palette colours. A real job photo can sit in the body as it is.
- **Font:** Arial / Liberation Sans. Bold for headings, regular for body text.
- **Logo:** use a file from `brand/logos/` unchanged. Use the white logo on brown and the brown logo on cream or white.
- **Text:** keep it short. If it can't be read on a phone screen in 3 seconds, cut words.
- **Privacy:** no client names, faces, screens, addresses or plate numbers unless the client has agreed.
- **Export:** JPG for photos and PNG for graphics with text. Keep files under 5 MB. Name them `image-1.jpg`, `image-2.png`, and so on.

## 3. Writing the caption

1. **Hook** (1 line, with an emoji if it fits), e.g. "🛠️ Another one done."
2. **Body** (2–4 short lines): what was done and why it matters to the customer.
3. **Service list** (optional): ✅ bullet list.
4. **Call to action**: one clear step.
5. **Contact block**, exactly: `📞 +679 846 3328 · 🌐 www.12netsolution.com`
6. **Hashtags**: 5–10 from the standard list, with `#12NetSolution` first.

LinkedIn version: same facts, slightly more formal, fewer emojis.

## 4. Brand check (before approval)

Tick every box in the post's `post.md` notes before setting `status: approved`:

- [ ] Only palette colours: Gold `#F59E0B`, Espresso `#332519`, Cream `#F4EEE3`, Ink `#2E2318`, White
- [ ] Arial / Liberation Sans, with bold headings
- [ ] Correct logo file, not stretched or recoloured
- [ ] "12Net Solution" spelled correctly everywhere
- [ ] Contact block exact; no bank details
- [ ] Right size for the channel (default 1080 × 1080)
- [ ] One clear call to action
- [ ] Client privacy respected
- [ ] Spelling checked

If any box fails, fix it before approval. Don't post an off-brand version "just this once".

## 5. Publishing

Follow [docs/workflow.md](workflow.md): approve → push to `main` → schedule in Buffer →
post to the Nadi Community group by hand → record live links in `post.md`.

## 6. Changing the standard

The brand can change, but only on purpose:

1. Waqa decides the change and updates the Notion *Brand kit page*.
2. Update `brand/brand-guide.md`, `brand/tokens.json` and any affected templates in the same commit.
3. Bump the **Version** at the top of this SOP and add a line to the change log.
4. Don't edit posts that are already live. The new standard applies from the next post.

## Change log

| Date | Version | Change |
|------|---------|--------|
| 2026-12-09 | 1 | SOP created. Palette, fonts and contact block pulled from the Notion Brand kit page (locked palette: gold header, espresso footer, cream body, ink text). |
