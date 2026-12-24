+++
title = "containerproxy-rs"
weight = 1

[extra]
group = "App serving"
tagline = "An engine that starts the containers of an application and proxies HTTP and WebSocket traffic into them."
status = "released"
repository = "https://github.com/trueopenseat/containerproxy-rs"
licence = "Apache-2.0"

[[extra.highlights]]
title = "Docker and Kubernetes"
text = "One container per instance through the Docker Engine API, or one pod with a service in front of it on Kubernetes."

[[extra.highlights]]
title = "The whole lifecycle"
text = "Starts an instance in the background, waits for its container to answer, routes traffic into it, counts heartbeats, and releases what is idle or too old."

[[extra.highlights]]
title = "Shared and warm containers"
text = "One container can serve several users through slots, and containers can be started ahead of time so the next user does not wait."

[[extra.highlights]]
title = "Survives a restart"
text = "What the engine knows can be kept in memory or in SQLite. After a restart it finds its instances again and adopts the containers that are still there."

[[extra.highlights]]
title = "Metrics and events"
text = "Counters for every event, a list of recent events for an admin page, and Prometheus text for what is running right now."
+++

## What it is for

containerproxy-rs is a library, not a server. A server that hosts data
applications for signed-in users builds on it;
[appproxy-rs](@/products/appproxy-rs.md) is that server.

## Install

Version 0.1.0 is on [crates.io](https://crates.io/crates/containerproxy):

```sh
cargo add containerproxy
cargo add containerproxy-docker       # or containerproxy-kubernetes
cargo add containerproxy-sqlite       # optional: keep state in a file
```

## Where it stands

The model, the lifecycle, the reverse proxy, both backends, the state store,
slots and the metrics are done. The backends are tested against a stand-in for
the Docker and Kubernetes APIs; neither has been verified against a real
container runtime yet. A state store does not make several active servers
safe: there is no lease on an instance.
