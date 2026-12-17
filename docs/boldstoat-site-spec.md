# Bold Stoat — website specification

Build a minimal, single-page static website for Bold Stoat. This is an early-stage business presence, not a fully developed marketing website. Keep the implementation small and easy to replace or extend.

## Stack

- Hugo (the Go-based static site generator), using a current stable release.
- No third-party theme, template pack, CSS framework, JavaScript, Node.js or external fonts.
- Write the HTML and CSS from scratch, using only the Hugo layout required to render the page.
- Make the generated static files deployable to GitHub Pages via GitHub Actions. Pin the Hugo version in the workflow and use GitHub's official Pages deployment actions.
- Intended canonical URL: `https://boldstoat.com/`. Keep the base URL configurable for previews. Do not change DNS or registrar settings.

## Page content

Use the following copy as the initial placeholder. Do not invent clients, testimonials, a team, a legal entity or commercial claims.

**Bold Stoat**

Making software modernisation more accessible to small and medium-sized businesses.

We are exploring how AI-enabled software engineering can make it practical for established businesses to replace ageing software and reduce technical debt.

Get in touch: [boldstoat@0x5.uk](mailto:boldstoat@0x5.uk)

## Visual design

- A single, restrained content column, centred horizontally with generous whitespace. Responsive on mobile and desktop.
- Warm off-white background, near-black text and one muted rust accent, used sparingly. Use system fonts.
- Original SVG stoat logo: simple, distinctive silhouette of a stoat with an elongated body and black-tipped tail. Clean shapes, no gradients, no text inside the SVG. It should remain recognisable at favicon size. Do not use stock art or download existing logos.
- Display the logo above the Bold Stoat wordmark. Reuse the SVG as the favicon.
- Accessible semantic HTML, readable font sizes, good colour contrast and visible keyboard focus. No decorative animation, cards, gradients or shadows.

## Files and deployment

Keep the repository structure approximately as follows:

```text
hugo.toml
content/_index.md
layouts/home.html
static/css/site.css
static/images/stoat.svg
.github/workflows/pages.yml
.gitignore
README.md
```

Use the layout paths appropriate to the chosen Hugo version. Keep the page copy in `content/_index.md` and the presentation in the layout and stylesheet. Include basic page title, description, viewport and favicon metadata. Disable unused Hugo outputs such as RSS if practical.

The workflow should build with `hugo --minify` and publish `public/` through GitHub Pages. Use minimal permissions. The README should document `hugo server`, the production build, Pages setup and custom-domain configuration. Do not commit generated output or secrets.

GitHub Pages restricts use for running online businesses. This first version is strictly informational, but review its suitability before public deployment; if uncertain, use a commercial-friendly static host with the same generated output. Do not add transactional functionality. Reference: https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits

## Acceptance criteria

- `hugo --minify` succeeds from a clean checkout.
- One working homepage with the SVG stoat, name, short text and correct clickable email address.
- Looks good on a narrow phone screen and a desktop without horizontal overflow.
- All assets are local; no third-party runtime requests, tracking, cookies or scripts.
- No additional pages, hiring section, navigation, blog, contact form, CMS, analytics or branding system at this stage.
- Verify locally, provide a short summary of the files created and any manual deployment steps. Stop there.

---

give me the same local run experience as https://github.com/timabell/0x5.uk/blob/main/up-docker
