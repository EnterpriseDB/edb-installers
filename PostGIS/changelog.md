# Changelog

<!--
## [X.Y.Z-N] - YYYY-MM-DD

- **Security:**
- **Enhancement:**
- **Fix:**
- **Changed:**
- **Dependencies:**
  - Updated `package` to `version`
-->

## [3.6.4-1] (macOS) - 2026-12-09

- **Security:** Rebuilt for the PostgreSQL minor releases of 2026-11-12. CVE-2026-6460 (concurrent changes of composite types) needs C-language extensions to be rebuilt for full protection. Related fixes in the same release: CVE-2026-116306, CVE-2026-120142, CVE-2026-120151. See the [PostgreSQL 18.7 release notes](https://www.postgresql.org/docs/release/18.7/).
- **Enhancement:** Added MVT and Geobuf support (`ST_AsMVT`, `ST_AsGeobuf`) by building with `protobuf-c` `1.5.2`. The previous installer was built without protobuf.
- **Enhancement:** The installer does not overwrite or remove the PostgreSQL server's own libraries (libz, libxml2, libzstd, ...). The build is checked against the server, and an install and uninstall check runs in CI.
- **Fix:** Third-party license file now lists SFCGAL, GMP, MPFR, PCRE2, SQLite and protobuf-c.
- **Changed:** PostGIS `3.6.4` is built against:
  - PostgreSQL `18.7`
  - PostgreSQL `17.12`
  - PostgreSQL `16.16`
  - PostgreSQL `15.20`
  - A module built against a newer minor release can need symbols that older minors do not export, so use these PostgreSQL versions or newer.
