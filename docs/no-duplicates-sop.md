# SOP — No Duplicate Posts

| | |
|---|---|
| **SOP ID** | SOCIAL-02 |
| **Version** | 1 |
| **Owner** | Waqa (12Net Solution) |
| **Applies to** | Every post scheduled or published to the Facebook Page, LinkedIn Page and Nadi Community group |

## Purpose

The same post going out twice looks careless and spammy, and it costs trust. Every image and
message goes out **once per channel**. The only exception is when Waqa asks for a repost on purpose.

## The rule

> **One image → one post folder → one Buffer post per channel.**
> If any check below finds a match, **stop and ask Waqa** before going further.

## 1. When a new image arrives

1. Run the duplicate check on the image:
   ```bash
   ./scripts/check-duplicate.sh path/to/image.jpg
   ```
   It compares the image's fingerprint (SHA-256) with every image already in `posts/`.
   - **No match:** carry on.
   - **Match:** this exact image is already used. Tell Waqa which post folder has it and
     its status, and don't create a new post unless he says it's a deliberate repost.
2. Also look for a **similar post in the last 14 days**: same job, same offer, same headline,
   even with a different image. If one exists, ask Waqa before writing another.
3. Create the folder with `./scripts/new-post.sh <slug>` and record the fingerprint in
   `post.md` under `image_sha256:`.

## 2. Before scheduling in Buffer

1. Open the post's `post.md`. If `status` is already `scheduled` or `posted`, or
   `buffer_post_id` is filled in, **do not schedule again**.
2. Check Buffer itself: list the **queued and sent** posts for each channel and look for the
   same image or caption. If it's there, don't create another. Record the existing ID instead.
3. Schedule **one** post per channel (Facebook Page, LinkedIn Page).

## 3. Right after scheduling

1. Save every `buffer_post_id` in `post.md` straight away and set `status: scheduled`.
2. Commit and push, so the record is safe even if the chat ends.

## 4. If something fails or times out

This is where duplicates usually happen.

- **Never just retry.** First list the channel's queued and sent posts in Buffer to see
  whether the post was created anyway.
  - It exists → record its ID, don't create another.
  - It doesn't exist → retry **once**, then check again.
- If you find a duplicate after the fact, delete the extra one from Buffer **only with Waqa's
  OK**, and keep the original.

## 5. Nadi Community group (posted by hand)

- Waqa posts there himself. Mark it in `post.md` under `posted_links` once it's up, so it
  isn't posted twice.
- The group goes through admin approval, so a post can take time to appear. **Don't repost
  while it's pending.** Check the group's pending posts first.

## 6. Deliberate reposts

Reposting a good post later is fine **when Waqa asks for it**:
- Use a new post folder with `repost_of: <original folder>` noted in `post.md`.
- Wait at least **30 days** after the original, and refresh the caption so it isn't word-for-word the same.

## Checklist (tick before scheduling)

- [ ] `check-duplicate.sh` shows no match, or Waqa approved a repost
- [ ] No similar post in the last 14 days, or Waqa approved
- [ ] `post.md` has no existing `buffer_post_id` and status is `draft` or `approved`
- [ ] Buffer queue and sent list checked for each channel: no match
- [ ] IDs recorded and pushed straight after scheduling

## Change log

| Date | Version | Change |
|------|---------|--------|
| 2026-12-09 | 1 | SOP created at Waqa's request: no duplicate posting. |
