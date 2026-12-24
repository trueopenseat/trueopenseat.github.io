+++
title = "OpenSeat Registry"
weight = 2

[extra]
group = "Platform"
tagline = "A package registry and supply-chain gate for R, Python, Julia, npm and agent plugins."
status = "in development"
repository = "https://github.com/trueopenseat/openseat-registry"
licence = "Apache-2.0"

[[extra.highlights]]
title = "Hosted, proxy and virtual repositories"
text = "Host your own packages, proxy an upstream registry, or combine several repositories behind one address."

[[extra.highlights]]
title = "Scanned before served"
text = "A proxy holds the first request for a file it has never seen while the file is fetched and scanned. Every download passes the gate."

[[extra.highlights]]
title = "Dated views"
text = "Ask for a repository as it was on a given day, so a build can be repeated against the same set of packages."

[[extra.highlights]]
title = "One host or many"
text = "Runs as one process on SQLite, or as several replicas over Postgres and S3. It is packaged as `.deb`, `.rpm`, a container image and a static binary."
+++

## Where it stands

The Registry is at an early stage. The registry core works and is tested, but
a release build does not yet serve a real package ecosystem: support for R,
Python, Julia, npm and agent plugins comes in later stages.
