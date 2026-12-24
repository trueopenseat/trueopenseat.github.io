+++
title = "rstoolap"
weight = 2

[extra]
group = "R packages"
tagline = "A DBI backend for Stoolap, an embedded SQL database written in Rust."
status = "released"
repository = "https://github.com/trueopenseat/rstoolap"
licence = "Apache-2.0"

[[extra.highlights]]
title = "DBI, as you know it"
text = "A driver, a connection, results and the DBI verbs. It makes Stoolap reachable from R the way RSQLite makes SQLite reachable."

[[extra.highlights]]
title = "No server to run"
text = "The database lives in memory or in a file, with multi-version concurrency control, indexes, a columnar store and window functions."

[[extra.highlights]]
title = "Works with dbplyr"
text = "dplyr verbs are translated to SQL, so you can query tables without writing SQL yourself."

[[extra.highlights]]
title = "Nothing to download at install time"
text = "The engine is inside the package as Rust source and is compiled when the package is built. Building it from source needs a Rust toolchain, 1.89 or newer."
+++

## Install

```r
install.packages("rstoolap", repos = "https://trueopenseat.r-universe.dev")
```

## Use

```r
library(DBI)
library(rstoolap)

con <- dbConnect(Stoolap())              # in memory
dbWriteTable(con, "mtcars", mtcars)
dbGetQuery(con, "SELECT cyl, AVG(mpg) AS mpg FROM mtcars GROUP BY cyl")
dbDisconnect(con)
```

## Credit

[Stoolap](https://stoolap.io) is the database engine; rstoolap is the R
interface to it.
