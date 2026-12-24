+++
title = "OpenSeat Hub"
weight = 1

[extra]
group = "Platform"
tagline = "Publish data applications, APIs, scripts and documents on your own infrastructure."
status = "in development"
replaces = "Posit Connect"
repository = "https://github.com/trueopenseat/openseat"
docs = "https://trueopenseat.github.io/openseat/"
licence = "Apache-2.0"

[[extra.highlights]]
title = "Deploy with one command, or from Git"
text = "A publisher runs `openseat deploy` in a project directory, or deploys from a branch or tag of a GitHub or GitLab repository. The Hub builds the environment from the project's lockfile and starts the application."

[[extra.highlights]]
title = "Applications, scripts and documents"
text = "FastAPI, Shiny for Python, Streamlit, Shiny for R, Plumber and Rust applications; Python, R, bash and Rust scripts; Quarto and R Markdown documents; static sites. Operators can define further content types."

[[extra.highlights]]
title = "Schedules"
text = "A script or a document runs at the times you set, in the time zone you choose."

[[extra.highlights]]
title = "Isolated applications"
text = "Each application runs as its own systemd unit with its own user, filesystem view and network namespace, under memory, process and CPU limits."

[[extra.highlights]]
title = "Sign-in and access rules"
text = "People sign in through an OpenID Connect or OAuth 2.0 provider. Every application is served at an address of its own, or at a custom domain, behind the access rules its publisher sets."

[[extra.highlights]]
title = "It tells you what it protects"
text = "`openseat-hub check` attempts every forbidden action on the host at hand, and the Hub refuses deployments that need a protection the check did not see hold."
+++

## Where it stands

The Hub is not released yet. You build it from source, or build the package
yourself. It is installed and fully tested on Ubuntu 24.04 (`x86_64`) only.

It is not yet a security boundary: nobody but its authors has read the parts
that isolate applications, and nothing is signed. Before you use it for code
you do not trust, read the
[status](https://trueopenseat.github.io/openseat/dev/start/status/) and the
[known limitations](https://trueopenseat.github.io/openseat/dev/start/known-limitations/).

## Documentation

The Hub has a documentation site of its own:
[trueopenseat.github.io/openseat](https://trueopenseat.github.io/openseat/).
Good places to start are
[installing](https://trueopenseat.github.io/openseat/dev/start/install/),
[content types](https://trueopenseat.github.io/openseat/dev/publish/content-types/)
and
[coming from Posit Connect](https://trueopenseat.github.io/openseat/dev/start/from-connect/).

## Written in Rust

The server (`openseat-hub`) and its command-line tool (`openseat`) are written
in Rust.
