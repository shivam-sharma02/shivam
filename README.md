# Shivam — Working Notebook

A personal blog. Astro + MDX, vanilla CSS, no framework.

## Run it

```bash
npm install      # already done once
npm run dev      # local server at http://localhost:4321
npm run build    # static site → dist/
npm run preview  # serve dist/ locally
```

## Where things live

```
src/
├── consts.ts                   # site title, author, URL — edit these first
├── content.config.ts           # post schema (title, description, date, tags)
├── content/posts/*.mdx         # blog posts — write here
├── layouts/Base.astro          # the page shell
├── components/                 # Header, Footer, Wordmark, ThemeToggle, BaseHead
├── pages/
│   ├── index.astro             # homepage (post list)
│   ├── about.astro             # /about
│   ├── now.astro               # /now (Sivers-style)
│   ├── 404.astro
│   ├── posts/[...slug].astro   # individual post pages
│   ├── rss.xml.ts              # RSS feed
│   └── llms.txt.ts             # for AI / answer-engine crawlers
└── styles/global.css           # the entire design system

public/
├── favicon.svg                 # editable hand-made S monogram
├── og-default.svg              # social-share image (1200×630)
└── robots.txt
```

## Writing a new post

Drop a `.mdx` file in `src/content/posts/`. Frontmatter:

```yaml
---
title: "Some specific problem"
description: "One sentence hook for index pages, RSS, and search engines."
date: 2026-05-07          # YYYY-MM-DD
tags: ["agentic-ai"]      # optional
draft: false              # set true to hide
updated: 2026-05-09       # optional, shown at the bottom
---
```

The post body is plain markdown / MDX. Code blocks, blockquotes,
images, all styled. The first paragraph gets a drop cap automatically.

## What to edit before going live

1. **`src/consts.ts`** — the `SITE.url` is currently `https://shivam.dev`.
   Change to whatever domain you actually buy. Also fill in
   `social.github`, `social.twitter`, `social.linkedin` when you have them.
2. **`astro.config.mjs`** — the `site` field; mirror the URL above.
3. **`public/robots.txt`** — the `Sitemap:` line URL.
4. **`src/pages/about.astro`** — read it; tweak the voice / facts to your taste.
5. **`src/pages/now.astro`** — update whenever your focus changes (monthly-ish).

## Deploying

This builds to a static site. Easiest free hosts:

- **Cloudflare Pages** — connect a Git repo, build command `npm run build`,
  output dir `dist`, done.
- **Netlify** — same.
- **Vercel** — same.

Custom domain → DNS → done. No server needed.

## Design notes

- Type: **Fraunces** (display, variable axes used: opsz, SOFT, WONK),
  **Newsreader** (body), **IBM Plex Mono** (metadata + code).
  All loaded from Google Fonts.
- Colour: warm cream paper / deep ink, single sienna accent.
  Dark mode is a warm-dark, not pitch black.
- Layout: single column, ~620px wide reading measure.
- Distinguishing details: drop caps on post bodies, post numbers
  (`#001`, `#002`…) in mono, `§` glyph as horizontal-rule replacement,
  tabular figures for dates, italic flourish on the wordmark `S`.
- All design tokens live as CSS custom properties in
  `src/styles/global.css`. Change `--accent` there to recolour the site.

## SEO + GEO checklist (already in place)

- Per-page meta + Open Graph + Twitter cards
- JSON-LD structured data: `Person` everywhere, `Blog` on home,
  `BlogPosting` per post, `AboutPage` on /about
- `sitemap-index.xml` (auto, via `@astrojs/sitemap`)
- `rss.xml`
- `llms.txt` at root — discoverable summary for ChatGPT, Perplexity, Claude
- `robots.txt` permissive to AI crawlers (GPTBot, ClaudeBot, PerplexityBot,
  Google-Extended, Applebot-Extended)
- Semantic HTML (`<article>`, `<time>`, proper heading hierarchy)
- Canonical URLs on every page
- No tracking, no analytics, no cookies
