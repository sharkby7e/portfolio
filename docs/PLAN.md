# Context

Portfolio and blog for `sidquinsaat.com`, styled like Knight's Tour (`~/lab/knights_tour`), which is moving to `knight.sidquinsaat.com`. A brief outage during the cutover is fine.

# Progress

- [x] 0. Coming soon page on the apex, with old game links redirected
- [x] 1. Layout and home page
- [ ] 2. Blog: posts and tags, public pages, Atom feed
- [ ] 3. Login and rich text editor for writing posts
- [x] 4. Redirect old game links to `knight.`
- [ ] 5. Deploy and cut over

---

## Step 0 — Coming soon page
Live placeholder until step 1 replaces it; also covers step 4.

## Step 1 — Layout and home page
Intro, projects (Knight's Tour, Pillard), contact and resume links, link preview.

## Step 2 — Blog
Postgres-backed posts with drafts and tags; list, post and tag pages.

## Step 3 — Writing posts
Single-user login (Rails auth generator, no signup); Action Text editor with image uploads.

## Step 4 — Old links
`/tours`, `/tours/:id` and `/stats` permanently redirect to `knight.`.

## Step 5 — Cut over
Game is live on `knight.`; first remove apex and `www` from its deploy config and redeploy it. Own database on the shared Postgres; persist and back up uploads and data. Submit the sitemap in Search Console.
