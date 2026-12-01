# amanjaiswal.co.uk

Aman Jaiswal's personal site: one page, `index.html`, served by GitHub Pages at
https://amanjaiswal.co.uk/.

## How it is published

`.github/workflows/pages.yml` builds and deploys the site on every push to `main`, including
edits made on github.com. The build (`.github/scripts/build-site.sh`) copies the tracked files
and stamps the sitemap dates. There is no CSS framework or compile step: each page carries its
own CSS in a `<style>` block, so the branch as committed is exactly what visitors get.

- It deploys only when **Settings → Pages → Build and deployment → Source** is
  **GitHub Actions**. While the source is "Deploy from a branch", GitHub publishes the branch
  as it is, which serves the same page; only the sitemap dates differ.
- `_config.yml` is used only by branch publishing.
- Fonts are self-hosted in `assets/fonts/` (Instrument Serif, Inter and Fira Code, OFL
  licences beside them).

## Design

- Colours are tokens on `:root` at the top of the `<style>` block in `index.html`: warm paper
  and ink in light mode, graphite in dark, one vermilion accent. The page follows the system
  theme; the header toggle overrides it and remembers the choice in `localStorage`.
- The Duefree section keeps its own dark panel in both themes (the `--df-*` tokens), so the
  app's dark screenshots sit on a matching ground.
- Store badges in `assets/badges/` are Apple's and Google's official artwork; the footer
  carries their trademark lines. Keep both together.

## Search and sharing

- `sitemap.xml` lists the home page and the dissertation PDF. The build sets each `lastmod`
  from git history. Add the CV to it once the CV PDF says Duefree is live on Google Play and
  the App Store, as the page does (regenerate it in FlowCV, then set the PDF's Title, Subject,
  Keywords and Author again).
- The structured data (JSON-LD in `<head>`) describes the person this page is about. Keep it
  in step with what the page says.
- `assets/og-image-2026-12.png` is the image LinkedIn, Slack, WhatsApp and X show (the older
  `og-image.png` stays for links shared before). If it changes, save it under a new file name
  and update `og:image`, then re-scrape the page in LinkedIn's Post Inspector (LinkedIn caches
  previews).
- Keep the favicon URLs (`/favicon.ico`, `/favicon.svg`, `/favicon-96.png`,
  `/apple-touch-icon.png`) unchanged: Google caches the favicon it shows in results.

### When the job title or employer changes

Update these together: the `<title>`, the meta description, `og:title`, `og:description`,
`og:image:alt` and `twitter:image:alt`, the JSON-LD (`jobTitle`, `worksFor`, `description`,
and the ProfilePage `name`, which repeats the `<title>`), the hero's lede, the hero facts, the
Approach section's examples and the Experience section. The og image names the employer
(Blocvue), so a new role needs a new og image, saved under a new file name as above. The CV
PDF's Title, Subject and Keywords name both; they were set after the FlowCV export, so a new
export needs them set again.
