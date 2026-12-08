# Posting workflow

1. **Idea** — Waqa gives the idea (and any photo) in chat.
2. **Create** — Claude makes the post folder with `scripts/new-post.sh`, builds the
   image from `templates/images/post-frame-1080.png` and writes the captions in
   `post.md` (`status: draft`). Everything follows [brand-sop.md](brand-sop.md).
   The brand check in `post.md` must be fully ticked before step 3.
3. **Approve** — Waqa reviews and says yes → `status: approved`.
4. **Push** — The folder is committed and pushed to `main`, so the image has its
   public `raw.githubusercontent.com` link.
5. **Schedule** — Claude creates the Buffer post using that image link for the
   Facebook Page and LinkedIn Page → `status: scheduled`, `buffer_post_id` filled in.
6. **Groups** — Buffer can't post to Facebook groups, so the Nadi Community
   group post is done by hand using the same caption and image.
7. **Record** — After it goes live → `status: posted`, add the live links.

## Campaigns

When a set of posts shares images or a message (e.g. the hospitality outreach),
keep the shared images in `campaigns/<name>/images/` and set `campaign:` in each
post's `post.md`.

## Rules

- Public repo: no customer names without permission, no invoices, no passwords.
- Keep images under ~5 MB (JPG for photos, PNG for graphics with text).
- Never delete or rename an image after it's posted — the live post links to it.
