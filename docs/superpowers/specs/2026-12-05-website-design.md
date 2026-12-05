# OpenSeat website: design

Date: 2026-12-05. Status: awaiting approval.

## Intent

A public website for the trueopenseat organisation at
`https://trueopenseat.github.io`. Its first job is to state the manifesto:
OpenSeat brings true open-source products to everyone, free of charge, because
open source and completely free is a fair offer. Everything else on the site
supports that statement.

## Goals

1. A home page that leads with the manifesto statement and the name with its
   pronunciation: **OpenSeat** /əu.pən'si:t/.
2. A full manifesto page. The page and its place in the navigation exist now;
   the full text is written later.
3. A blog: a list of posts, one page per post, tags, and an Atom feed.
4. A product list, and one page per product (Hub, Registry, Studio).
5. One product-page template. Adding a product means adding one Markdown file.

## Non-goals

- Product documentation (installation guides, reference). Those stay in the
  product repositories for now.
- Comments, analytics, newsletter sign-up, translations.
- A packaged theme for other repositories. The templates are written so they
  can be moved into a theme later, but that is not done now.

## Anti-goals

- No trackers, no third-party fonts, scripts or CDNs. A site whose message is
  "fair offer" must not load anything from a party the visitor did not choose.
- No claims the products cannot back. The Hub and Registry are not released and
  the Studio is a specification; every product page shows its real status.

## Approaches

| Approach | Trade-off | Decision |
|---|---|---|
| Zola | Rust, one binary, blog, tags, feeds and Sass built in; smaller theme ecosystem, so templates are our own | **Chosen by the owner** |
| Hugo | Most mature; written in Go, harder template language | Rejected: outside the Rust ecosystem for no gain |
| MkDocs | Strong for documentation; a manifesto page and blog work against it | Rejected for this site; possible later for product docs |
| Custom Rust generator | Full control; a generator to maintain instead of products | Rejected; content is plain Markdown, so a later move stays cheap |

## Design

### Pages

| URL | Source | Template |
|---|---|---|
| `/` | `content/_index.md` | `index.html`: name and pronunciation, manifesto statement, link to the full manifesto, product cards, latest three blog posts |
| `/manifesto/` | `content/manifesto.md` | `page.html` |
| `/products/` | `content/products/_index.md` | `products.html`: one card per product |
| `/products/<name>/` | `content/products/<name>.md` | `product.html` |
| `/blog/` | `content/blog/_index.md` | `blog.html`: posts newest first, paginated |
| `/blog/<slug>/` | `content/blog/<date>-<slug>.md` | `post.html` |
| `/tags/`, `/tags/<tag>/` | taxonomy | `tags/list.html`, `tags/single.html` |
| `/atom.xml` | generated | built in |
| 404 | generated | `404.html` |

All templates extend `base.html` (header with name and navigation, footer with
licence and link to the GitHub organisation).

### Product page template

A product is one Markdown file. The body is free text. The front matter carries
the fields the template lays out the same way for every product:

```toml
+++
title = "OpenSeat Hub"
weight = 1                      # order in the product list
[extra]
tagline = "Publish data applications and APIs on your own infrastructure."
status = "in development"       # "specification" | "in development" | "released"
replaces = "Posit Connect"      # optional
repository = "https://github.com/trueopenseat/openseat"
licence = "Apache-2.0"
highlights = ["...", "..."]     # short list shown as cards
+++
```

A product card on the home page and on `/products/` is a shared template
partial (`partials/product-card.html`), so the list and the pages cannot drift
apart. A missing required field fails the build rather than rendering a gap.

### Content at launch

- Home: a short manifesto statement in the owner's words (true open source,
  free of charge for everyone, a fair offer).
- Manifesto page: marked `draft = true`, so it is not published and the home
  page hides its link until the text is written and the flag removed.
- Products: Hub, Registry and Studio, with descriptions and status taken from
  the READMEs and specifications in their repositories.
- Blog: one short first post announcing the site, so the list, the post page
  and the feed are exercised by real content.

### Look

Hand-written Sass compiled by Zola. System font stack, one accent colour,
light and dark from the visitor's system setting, readable line length,
works without JavaScript. No logo exists yet, so the wordmark is text.

### Build and deployment

- `zola.toml` at the repository root; Zola version pinned in one place in the
  workflow, to the newest release at build time.
- `.github/workflows/pages.yml`: on a push to `main`, build with `zola build`
  and deploy with GitHub's Pages actions. Pull requests run `zola check` and
  `zola build` only.
- The owner must set Settings → Pages → Source to "GitHub Actions". The
  repository is private; Pages serves a private repository only on some
  organisation plans, otherwise it has to be made public.

## Calls made by the builder (not decided by the owner)

1. Product pages live in this repository, one file each.
2. Templates sit at the top level (`templates/`), not in a `themes/` folder.
3. The pronunciation is written exactly as the owner gave it.
4. The site shows "OpenSeat" as the name (the Hub's README says "True Open
   Seat"; the organisation is "trueopenseat").
5. Site code is Apache-2.0, as the products are; site text is CC BY 4.0.
6. No search for now; three products and a handful of posts do not need it.
7. The first commit goes to `main`, since the repository is empty.

## Left to the builder

Template markup, the exact colours and spacing, the wording of product
descriptions (within what the repositories state), and the file layout of the
Sass.
