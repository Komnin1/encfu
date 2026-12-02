# Plan: publishing the EnCFU pages on GitHub

## Now (done 2026-12-01)
1. Site folder prepared: `index.html` (start page), `manual.html`, `privacy.html`, `support.html`, `.nojekyll`.
2. `sync.sh` copies the pages from `../App Store/` (the source) without the developer notes.
3. Pushed to the **private** repository `Komnin1/encfu`. Only the owner can see it. GitHub Pages is **not** turned on.

## Why the pages are not online yet
- On a free GitHub account, GitHub Pages works only for public repositories.
- With GitHub Pro, Pages can be built from a private repository, but the website itself is still public.
- A website that only you can open needs GitHub Enterprise Cloud. It is no use for the App Store,
  because Apple's reviewers and users must be able to open the Privacy Policy and Support URLs.

## When you are ready to publish (before the first App Store submission)
1. Check the pages: developer name exactly as in the Apple Developer enrolment, effective date, contact email.
2. Run `./sync.sh`, then commit and push.
3. Either make the repository public (Settings ▸ General ▸ Danger Zone ▸ Change visibility), or keep it private
   and use GitHub Pro.
4. Settings ▸ Pages ▸ Build and deployment ▸ Source: Deploy from a branch ▸ `main` ▸ `/ (root)` ▸ Save.
5. After a minute the pages are at:
   - https://komnin1.github.io/encfu/ (start page)
   - https://komnin1.github.io/encfu/privacy.html  → App Store Connect "Privacy Policy URL"
   - https://komnin1.github.io/encfu/support.html  → App Store Connect "Support URL"
   - https://komnin1.github.io/encfu/manual.html
6. Open each address on the iPhone (light and dark mode) and check the links between the pages.
7. Optional: a custom domain later (Settings ▸ Pages ▸ Custom domain). Changing the address later means
   updating App Store Connect too, so choose before the first submission.

## Keeping them current
Edit the page in `Analysis/Store pages/App Store/`, rebuild the app (the build bundles the same files),
then `./sync.sh`, commit and push. Change the policy's effective date when the data handling changes.
