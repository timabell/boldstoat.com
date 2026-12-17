# Bold Stoat

Static site for [boldstoat.com](https://boldstoat.com/), built with [Hugo](https://gohugo.io/). No theme, JavaScript or external assets.

- Homepage copy: `content/_index.md`
- Hiring page copy (served at `/hiring/`): `content/hiring.md`
- Visible page heading: `heading` in its front matter (falls back to `title`)
- Browser and search-result title for a page: `pageTitlePrefix` in its front matter (falls back to `title`; " | Bold Stoat" is appended)
- Layout (shared by all pages, with the logo and nav): `layouts/baseof.html`, with each page's body from `layouts/all.html` (or `layouts/404.html` for the not-found page)
- `robots.txt` (pointing crawlers at the generated `sitemap.xml`): `layouts/robots.txt`
- Nav links: `[[menus.main]]` in `hugo.toml`
- Contact details shown under every page heading: `[params.contact]` in `hugo.toml`
- Founder name and profile links (LinkedIn, GitHub and so on) used in the homepage's structured data for search engines: `[params.founder]` in `hugo.toml`
- Styles: `static/css/site.css`
- Logo and favicon: `static/images/stoat.svg`
- Link-preview image for LinkedIn, Slack and so on (PNG, because those sites don't show SVG): `static/images/social-preview.png`. Its path, size and tagline are in `[params.socialImage]` in `hugo.toml`. Regenerate it from the logo and those settings with `./generate-assets.sh` (needs hugo, jq, ImageMagick and the DejaVu Sans fonts) after changing any of them, and commit the result

The Hugo version is pinned in `mise.toml` and is used by the local scripts and the deployment workflow.

## Run locally

With Docker (nothing else to install):

```sh
./up-docker
```

With Hugo installed (for example `mise install`):

```sh
./up
```

Both serve the site with live reload on <http://localhost:1313/> and open it in a browser. Plain `hugo server` works too.

## Production build

```sh
hugo --minify
```

Output goes to `public/`, which is not committed. To build for a different address (for example a preview host), override the base URL:

```sh
hugo --minify --baseURL https://preview.example.org/
```

## Deploy to GitHub Pages

`.github/workflows/pages.yml` builds the site and publishes `public/` on every push to `main`, and can be run manually from the Actions tab.

One-off setup in the GitHub repository:

1. Settings → Pages → Build and deployment → Source: **GitHub Actions**.
2. Push to `main` (or run the workflow manually).

The workflow builds with the base URL GitHub Pages reports, so the site works at the default `*.github.io` address and at a custom domain.

### Custom domain

1. Settings → Pages → Custom domain: enter `boldstoat.com` and save. With the Actions publishing source no `CNAME` file is needed.
2. At the DNS provider, point the domain at GitHub Pages as described in [Managing a custom domain for your GitHub Pages site](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site): `A`/`AAAA` records on the apex, and optionally a `CNAME` for `www` pointing at `<user>.github.io`.
3. Optionally [verify the domain](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/verifying-your-custom-domain-for-github-pages) for the account to prevent takeover.
4. Once the certificate has been issued, tick **Enforce HTTPS**.

### Hosting suitability

GitHub Pages is [not intended for running an online business](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits). This site is purely informational, but review that before going public. If in doubt, deploy the same `public/` output to a commercial-friendly static host instead.
