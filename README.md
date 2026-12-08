# 12net-social

Social media content for **12Net Solution** (IT, CCTV & WiFi services — Nadi, Fiji).

This repo stores the advert images and captions for posts to the 12Net Solution
**Facebook Page**, **LinkedIn Company Page** and the **Nadi Community** Facebook group.
Buffer reads each image from its public GitHub link, so every post's image has a
permanent URL.

## Folder layout

```
12net-social/
├── posts/                    # One folder per post, sorted by year/month
│   └── 2026/
│       └── 12/
│           └── 2026-12-09-cctv-promo/
│               ├── post.md       # Caption, channels, status, Buffer ID
│               └── image-1.jpg   # Image(s) for the post
├── campaigns/                # Images and copy reused across a campaign
│   ├── hospitality-outreach/     # Hotels/resorts: free CCTV/WiFi site check
│   └── google-reviews/           # Asking customers for Google reviews
├── brand/                    # Logos, colours, voice, stock photos
│   ├── logos/
│   ├── photos/
│   └── brand-guide.md
├── templates/                # Starter files to copy for new posts
│   ├── post-template.md
│   ├── captions.md
│   └── images/
├── docs/
│   ├── workflow.md           # Idea → image → approval → Buffer → posted
│   └── naming.md             # File and folder naming rules
└── scripts/
    └── new-post.sh           # Creates a new post folder from the template
```

## Image links for Buffer

Any image on `main` can be reached at:

```
https://raw.githubusercontent.com/Waqa90/12net-social/main/<path-to-image>
```

Example:
`https://raw.githubusercontent.com/Waqa90/12net-social/main/posts/2026/12/2026-12-09-cctv-promo/image-1.jpg`

> This repo is **public**. Do not put customer details, invoices, passwords or
> anything private in it — only content meant to be posted.

## Quick start

```bash
./scripts/new-post.sh cctv-promo        # creates posts/YYYY/MM/YYYY-MM-DD-cctv-promo/
```

Then add the image, fill in `post.md`, and push to `main`. See
[docs/workflow.md](docs/workflow.md).
