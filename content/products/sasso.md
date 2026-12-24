+++
title = "sasso"
weight = 1

[extra]
group = "R packages"
tagline = "Compile Sass to CSS from R, with a pure-Rust compiler behind the interface of the sass package."
status = "released"
repository = "https://github.com/trueopenseat/sasso"
licence = "MIT"

[[extra.highlights]]
title = "The interface you know"
text = "`sass()`, `sass_options()`, `sass_layer()`, `sass_bundle()`, `sass_file()`, the font helpers and the file cache behave as in the sass package. Switching is a matter of loading `sasso` instead."

[[extra.highlights]]
title = "A Rust compiler"
text = "Stylesheets are compiled by the sasso Rust library, which aims to produce the same output as dart-sass. LibSass is not included."

[[extra.highlights]]
title = "Nothing to download at install time"
text = "The Rust dependencies are inside the package. Building it from source needs a Rust toolchain, 1.74 or newer."
+++

## Install

```r
install.packages("sasso", repos = "https://trueopenseat.r-universe.dev")
```

## Credit

The R interface is the one defined by the
[sass](https://github.com/rstudio/sass) package. The compiler is the
[sasso](https://github.com/momiji-rs/sasso) Rust library, which this package
bundles.
