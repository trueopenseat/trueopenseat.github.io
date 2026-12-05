+++
title = "OpenSeat Hub"
weight = 1

[extra]
tagline = "Publish data applications and APIs on your own infrastructure."
status = "in development"
replaces = "Posit Connect"
repository = "https://github.com/trueopenseat/openseat"
licence = "Apache-2.0"

[[extra.highlights]]
title = "Deploy with one command"
text = "A publisher runs `openseat deploy` in a project directory. The Hub builds the environment from the project's lockfile and starts the application."

[[extra.highlights]]
title = "R and Python"
text = "FastAPI, Shiny for Python, Streamlit, Shiny for R and Plumber work today. Operators can define further content types."

[[extra.highlights]]
title = "Isolated applications"
text = "Each application runs as its own systemd unit with its own user, filesystem view and network namespace, under memory, process and CPU limits."

[[extra.highlights]]
title = "Sign-in and access rules"
text = "Every application is served at a host name of its own, behind the Hub's sign-in and the access rules its publisher sets."
+++

## Where it stands

The Hub is not released yet. The code implements the first stage of its
specification and is tested on Ubuntu 24.04. Today you build it from source or
build the Debian package yourself.

## Written in Rust

The server (`openseat-hub`) and its command-line tool (`openseat`) are written
in Rust.
