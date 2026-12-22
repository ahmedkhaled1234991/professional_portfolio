# Release v1.0.0: GitHub Pages

**Project:** `professional_portfolio`
**Flutter:** 3.41.2 (stable)
**Live URL:** `https://ahmedkhaled1234991.github.io/professional_portfolio/`

This assumes the repository is named `professional_portfolio`, sits under `ahmedkhaled1234991`, and uses the `main` branch.

## 1. Release notes

- First public release of the Flutter Web portfolio.
- Responsive layout for mobile, tablet and desktop.
- Case studies, experience, skills, architecture and published apps.
- CV download, LinkedIn, GitHub, WhatsApp and email.

## 2. Before releasing

- [ ] Store chips in `published_apps_section.dart` work with the keyboard (Tab and Enter).
- [ ] Easacc end date and "Available immediately" are correct.
- [ ] You are happy for the CV and phone number to be public.
- [ ] All 13 store links open.
- [ ] `pubspec.lock`, fonts, photo and `web/Ahmed_Khaled_CV.pdf` are committed.
- [ ] Asset filenames match the code exactly, including upper and lower case.

In `web/index.html`, keep `<base href="$FLUTTER_BASE_HREF">` and use a full URL for link previews:

```html
<meta property="og:url" content="https://ahmedkhaled1234991.github.io/professional_portfolio/">
<meta property="og:image" content="https://ahmedkhaled1234991.github.io/professional_portfolio/icons/Icon-512.png">
<meta name="twitter:image" content="https://ahmedkhaled1234991.github.io/professional_portfolio/icons/Icon-512.png">
```

## 3. Test the release build locally

```bash
flutter clean
flutter pub get
flutter analyze
flutter test
flutter build web --release --wasm --base-href "/professional_portfolio/"
```

To preview it in a browser:

```bash
flutter run -d chrome --release --wasm
```

## 4. Enable GitHub Pages (once)

1. Open the repository on GitHub.
2. Go to **Settings → Pages**.
3. Under **Build and deployment**, set **Source** to **GitHub Actions**.

A private repository needs a paid GitHub plan to use Pages. The published site is public on personal accounts either way.

## 5. Add the workflow

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to GitHub Pages

on:
  push:
    tags: ['v*']
  workflow_dispatch:

permissions:
  contents: read
  pages: write
  id-token: write

concurrency:
  group: pages
  cancel-in-progress: false

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.41.2'
          channel: stable
          cache: true
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
      - run: flutter build web --release --wasm --base-href "/${{ github.event.repository.name }}/"
      - uses: actions/upload-pages-artifact@v5
        with:
          path: build/web

  deploy:
    needs: build
    runs-on: ubuntu-latest
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    steps:
      - id: deployment
        uses: actions/deploy-pages@v5
```

The `github-pages` environment may allow only the default branch to deploy. Because this workflow runs on tags, go to **Settings → Environments → github-pages → Deployment branches and tags** and add a tag rule `v*`.

## 6. Publish

```bash
git add .
git commit -m "Release v1.0.0"
git push origin main
git tag -a v1.0.0 -m "First public release"
git push origin v1.0.0
```

Follow the run in the **Actions** tab. If analysis or a test fails, nothing is deployed.

## 7. Check the live site

- [ ] Page loads on desktop and on a real phone.
- [ ] No missing files (404) in the browser console.
- [ ] Fonts and photo appear.
- [ ] Tabs scroll to the correct sections.
- [ ] CV downloads and opens.
- [ ] WhatsApp, email, LinkedIn and GitHub links work.
- [ ] Link preview looks right when shared.

## 8. Troubleshooting

| Problem | Fix |
|---|---|
| Blank page | Check that `--base-href` matches the repository name, with slashes on both ends |
| 404 on the site | Confirm the Pages source is GitHub Actions and the deploy job passed |
| Tag is rejected by the environment | Add the `v*` tag rule from section 5 |
| Old version still shows | Hard refresh or open a private window |
| Wasm warning about cross-origin isolation | GitHub Pages can't set those headers; Flutter should run single-threaded, so check that the page still works |

## 9. Updates and rollback

For an update, commit, push, then push a new tag such as `v1.0.1`.

To roll back, undo the bad commit and release it as a new version:

```bash
git revert <bad-commit>
git push origin main
git tag -a v1.0.2 -m "Rollback"
git push origin v1.0.2
```
