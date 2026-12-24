+++
title = "vpnsmgr-rs"
weight = 1

[extra]
group = "Tools"
tagline = "A manager for SoftEther VPN servers, for Windows, Linux, macOS and Android."
status = "released"
repository = "https://github.com/trueopenseat/vpnsmgr-rs"
licence = "Apache-2.0"

[[extra.highlights]]
title = "Every setting of the server"
text = "Server and virtual hub settings, easy setup, the certificate tool, the smart card manager and the update check: everything the official Windows manager covers."

[[extra.highlights]]
title = "Four systems"
text = "Windows, Linux and macOS on x64 and ARM64, and Android 8.0 or newer."

[[extra.highlights]]
title = "Talks to the server directly"
text = "It manages `vpnserver` and `vpnbridge` through the server's built-in JSON-RPC API, on SoftEther VPN 4.29 or newer."
+++

## Download

Builds for each release, with their checksums, are on the
[releases page](https://github.com/trueopenseat/vpnsmgr-rs/releases).

## An independent project

vpnsmgr-rs is its own implementation of the server manager, written from
scratch in Rust. It is not related to, made or endorsed by the University of
Tsukuba or the SoftEther VPN Project. "SoftEther" names the server it manages.
