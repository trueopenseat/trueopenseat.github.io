+++
title = "appproxy-rs"
weight = 2

[extra]
group = "App serving"
tagline = "Serves containerised data applications to signed-in users, one instance per user."
status = "released"
repository = "https://github.com/trueopenseat/appproxy-rs"
licence = "Apache-2.0"

[[extra.highlights]]
title = "A familiar configuration file"
text = "Reads a ShinyProxy-style `application.yml`. `appproxyd check` reports what the server would apply, and names every key it does not read."

[[extra.highlights]]
title = "Sign-in"
text = "A list of users with passwords, or an OpenID Connect provider. Each application says which users and groups may use it."

[[extra.highlights]]
title = "One instance per user, or shared"
text = "Start a container for each user on request, share one container between several users, or serve everybody from a pool with sticky, round-robin or least-connections balancing."

[[extra.highlights]]
title = "Administration and API"
text = "An admin page and a JSON API for applications, instances and recent events, with Prometheus metrics."

[[extra.highlights]]
title = "Bring your own front page"
text = "A directory of static files can be the front page and use the API to sign in, list applications and start them."

[[extra.highlights]]
title = "Kubernetes"
text = "A container image, a Helm chart and an operator that turns AppProxy resources into running servers."
+++

## How it is built

appproxy-rs builds on [containerproxy-rs](@/products/containerproxy-rs.md),
which starts the containers and proxies traffic into them. It is developed
specification first: one written case per behaviour, and the build runs every
case.

## Install

Version 0.1.0 is on [crates.io](https://crates.io/crates/appproxy). This
builds the server, `appproxyd`:

```sh
cargo install appproxy
```

The repository also has a `Dockerfile` for a container image, a Helm chart and
the operator's manifests.
