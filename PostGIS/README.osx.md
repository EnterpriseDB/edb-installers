# Building the PostGIS installer for macOS

This document describes how to build the PostGIS macOS installer from this
repository. See the [root README](../README.md) for what the installer
bundles and [`changelog.md`](changelog.md) for what changed in each release.

## Build environment

| | |
| --- | --- |
| Build machine | macOS 15 (Sequoia). macOS binaries can only be built on macOS. |
| Output | Universal binaries (arm64 + x86_64) |
| Minimum macOS for end users | 12 for PostgreSQL 15-17, 13 for PostgreSQL 18, 14 for PostgreSQL 19 |
| Toolchain | Xcode Command Line Tools and [Homebrew](https://brew.sh/) |
| Docs | `brew install docbook docbook-xsl imagemagick` |
| Licenses | `brew install dos2unix` |
| MVT and Geobuf | `brew install protobuf-c` (only the `protoc-c` compiler) |
| Installer | [BitRock InstallBuilder](https://installbuilder.com/) |

You also need a universal PostgreSQL installation of the same major version
(its `pg_config`, headers and libraries), from the
[server build](../server/README.osx.md). The installer needs a server at least
as new as the one PostGIS was built against.

## Third-party dependencies

The third-party libraries (GEOS, PROJ, GDAL, SFCGAL, ...) are compiled by EDB
from source as universal binaries. The packages are listed in
[`dependencies-dev.txt`](dependencies-dev.txt). Merge them all into one common
prefix, used as `<dep-prefix>` below.

The libraries the installer can ship are listed in
[`dependencies.txt`](dependencies.txt). PostGIS never installs over, or
removes, a library the PostgreSQL server already ships: the build bundles only
what the modules link and the server's `lib/` lacks (`libcurl` on PG15-17 is
installed only if absent).

## Generate the installer

1. Build PostGIS from the unpacked source into `<build-stage>`:

   ```
   export PG_ARCH_OSX_CFLAGS="-mmacosx-version-min=13 -arch x86_64 -arch arm64"
   export MACOSX_DEPLOYMENT_TARGET=13
   PostGIS/scripts/osx/compile.sh <source-dir> <dep-prefix> <pgsql-dir> <build-stage>
   ```

2. Set up a working directory that contains the source as
   `./postgis-<version>` and this repository as `./packaging-config`, set `STAGE`,
   `BUILD_STAGE`, `DEP_PREFIX`, `PGSQL` and `POSTGIS_VERSION`, then run:

   ```
   packaging-config/PostGIS/scripts/osx/prepare-staging-directory.sh
   server/scripts/osx/rewrite-dylib-refs.sh "$STAGE/PostGIS" <dep-prefix>/lib
   ```

   It assembles the PostGIS files, the bundled libraries and the InstallBuilder
   project in `$STAGE`; the second command makes them relocatable.
3. Generate the third-party license file into `$STAGE`:

   ```
   (cd packaging-config/PostGIS && bash license.sh)
   ```

4. Fill in the version placeholders (`PG_CURRENT_VERSION`, `PG_MAJOR_VERSION`,
   `PG_VERSION_POSTGIS`, `PG_BUILDNUM_POSTGIS`, `POSTGIS_MAJOR_VERSION`) in
   `$STAGE/installer.xml`.
5. Build the project with InstallBuilder for `osx`, with `$STAGE` as the
   working directory, to produce `postgis-<version>-osx.app`, then zip it:

   ```
   ditto -c -k --keepParent postgis-<version>-osx.app postgis-<version>-osx.zip
   ```

The installer reads `/etc/postgres-reg.ini` to find an existing PostgreSQL
installation and installs the PostGIS modules under its `lib/postgresql`.

## Signing and notarization

The build steps above do not sign or notarize anything. The released installer app is code-signed with EDB's Developer ID certificate and notarized with Apple, as a separate step after the build.
