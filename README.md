# OpenSeat website

The source of <https://trueopenseat.github.io>: the manifesto, the product
pages and the blog. Built with [Zola](https://www.getzola.org/) 0.22.0.

## Preview

Install Zola 0.22.0, then:

```sh
zola serve            # http://127.0.0.1:1111, reloads on change
zola serve --drafts   # also shows drafts, such as the manifesto page
scripts/check.sh      # build and check; CI runs the same script
```

A push to `main` builds and publishes the site
(`.github/workflows/pages.yml`).

## Layout

| Path | What it is |
|---|---|
| `content/_index.md` | Home page: headline, lead and the three principles |
| `content/manifesto.md` | The full manifesto (a draft until the text is written) |
| `content/products/` | One file per product |
| `content/blog/` | One file per post |
| `templates/` | Page templates; `product.html` renders every product |
| `sass/style.scss` | All styles |
| `config.toml` | Site name, pronunciation, address |

## Add a blog post

Create `content/blog/YYYY-MM-DD-some-title.md`. The date in the file name is
the post's date and `some-title` becomes its address.

```toml
+++
title = "The title"
description = "One sentence shown in the post list."

[taxonomies]
tags = ["announcements"]
+++

The text, in Markdown.
```

## Add a product

Create `content/products/<name>.md`. The body is free Markdown text; the
fields below are laid out the same way for every product.

```toml
+++
title = "OpenSeat Example"
weight = 4                      # position in the product list

[extra]
group = "Platform"              # required: one of the groups in content/products/_index.md
tagline = "One sentence that says what it does."        # required
status = "specification"        # required: "specification", "in development" or "released"
licence = "Apache-2.0"          # required
replaces = "Some Product"       # optional
repository = "https://github.com/trueopenseat/example"  # optional; public repositories only
docs = "https://trueopenseat.github.io/example/"        # optional; the product's own documentation site

[[extra.highlights]]            # required, one block per card
title = "Short title"
text = "One or two sentences."
+++
```

A missing required field, an unknown status or an unknown group stops the build
with a message that names the field. The groups of the product list, and
their order, are in the front matter of `content/products/_index.md`.

## Publish the manifesto

Write the text in `content/manifesto.md` and remove the line `draft = true`.
The links in the navigation and on the home page appear by themselves.

## Rules

- Nothing is loaded from another host: no trackers, fonts, scripts or CDNs.
  `scripts/check.sh` fails if a page does.
- A product page states the product's real status.

## Licence

Site code is licensed under Apache-2.0 (`LICENSE`). Site text is licensed
under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
