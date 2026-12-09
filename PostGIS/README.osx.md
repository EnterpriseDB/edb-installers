# PostGIS for macOS

This folder holds the files that build the PostGIS macOS installer. The
binaries are not built from this repository: the `mac-installer-pg.yml`
workflow in `postgis-packaging-foundation` builds PostGIS, assembles the
installer and tests it, one run per (PostgreSQL, PostGIS) pair. It takes this
repository (branch given as `packaging-ref`) as `./packaging-config`. See the
[root README](../README.md) for what the installer bundles and
[`changelog.md`](changelog.md) for what changed in each release.

| File | Used for |
| --- | --- |
| `scripts/osx/compile.sh` | Configure, build and install PostGIS (with docs) into a scratch `DESTDIR` |
| `scripts/osx/prepare-staging-directory.sh` | Assemble the `PostGIS` tree and the installer files |
| `license.sh` | Generate the third-party license file |
| `installer.xml.in`, `i18n/`, `resources/` | InstallBuilder project |
| `dependencies-dev.txt` | Packages the workflow downloads to build PostGIS |
| `dependencies.txt` | Libraries the installer may ship (informational) |

## Build requirements

| | |
| --- | --- |
| Build machine | macOS 15 (Sequoia). macOS binaries can only be built on macOS. |
| Output | Universal binaries (arm64 + x86_64) |
| Minimum macOS for end users | 12 for PostgreSQL 15-17, 13 for PostgreSQL 18, 14 for PostgreSQL 19 |
| Toolchain | Xcode Command Line Tools and [Homebrew](https://brew.sh/) |
| Docs | `brew install docbook docbook-xsl imagemagick` |
| Licenses | `brew install dos2unix` |
| MVT and Geobuf | `brew install protobuf-c` (only the `protoc-c` compiler; the library is our `protobuf-c` dependency) |
| Installer | [BitRock InstallBuilder](https://installbuilder.com/) |

PostGIS is built against a universal PostgreSQL installation of the same major
version (its `pg_config`, headers and libraries), taken from the
[server build](../server/README.osx.md). A PostGIS module needs a server at
least as new as the one it was built against. See `changelog.md` for the
versions of each release.

## Third-party dependencies

### Build-time dependencies

The third-party libraries are compiled by EDB from source as universal
binaries. They are listed in
[`dependencies-dev.txt`](dependencies-dev.txt). The workflow merges all
packages of the file into one common prefix (`DEP_PREFIX`).

### Run-time dependencies

The libraries the installer can ship are listed in
[`dependencies.txt`](dependencies.txt). The list is informational: the build
bundles what the PostGIS modules and tools actually link (transitively),
minus every library the PostgreSQL server already ships.

PostGIS never installs over, or removes, a server library. The installer
extracts into the server's `lib/` folder, and its uninstaller deletes
everything it installed, so a bundled copy of a server library would break the
server. The rule is therefore decided from the server itself, not from a list:

- `prepare-staging-directory.sh` skips a library when the server's `lib/`
  already has a file of that name, so nothing needs updating when the server's
  libraries change.
- The workflow fails the build if a bundled file has the same name as a server
  file, or if a binary needs a library or function the server does not have.
- `libcurl` (needed by PROJ) is the exception: PG15-17 do not ship it, so it
  is bundled then, and the installer installs it only if it is absent.

The dependency libraries keep their default install names (for example
`libz.1.dylib`, `libgeos_c.1.dylib`) with an `@rpath` prefix, so a server
library resolves to the server's own copy whatever its version.

## The PostGIS tree

`prepare-staging-directory.sh` assembles the files below under `<stage>/PostGIS`:

| Path | Content |
| --- | --- |
| `bin/` | `shp2pgsql`, `pgsql2shp`, `raster2pgsql` |
| `lib/postgresql/` | PostGIS modules (`postgis-<major>.dylib`, etc.) |
| `lib/` | Runtime libraries: those the modules and tools link, transitively, except the ones already in the server's `lib/` (OpenSSL, zlib, libxml2, zstd, ...). The symlinks of the bundled libraries (`libgeos_c.dylib` -> `libgeos_c.1.dylib` -> the versioned file) are kept as symlinks |
| `share/` | Extension files, plus `proj` and `gdal` data. The installer puts `proj` and `gdal` in `<PostgreSQL>/share/`, where PROJ and GDAL look for them, and the extension files in the server's `share/postgresql` |
| `doc/postgis/` | `postgis.html` (built as `postgis-en.html` from 3.6), `style.css`, `images/`, PDF |
| `man/`, `utils/` | Man pages and the Perl utilities |

The workflow then makes the tree relocatable (`server/scripts/osx/rewrite-dylib-refs.sh`),
extracts `.dSYM` debug symbols (`server/scripts/osx/create-debug-symbols.sh`) and signs the
binaries.

## Creating the installer

The installer is built from the stage by the workflow (`$STAGE` with the
`PostGIS` tree and `debug_symbols`, and this repository as `./packaging-config`):

1. Generate the third-party license file into `$STAGE`:

   ```
   (cd packaging-config/PostGIS && bash license.sh)
   ```

2. Fill in the placeholders in `$STAGE/installer.xml` and point its paths at
   the staging root:

   ```
   X="$STAGE/installer.xml"
   sed -i '' "s/PG_CURRENT_VERSION/<pg-major>/g; s/PG_MAJOR_VERSION/<pg-major>/g" "$X"
   sed -i '' "s/PG_VERSION_POSTGIS/<postgis-version>/g; s/PG_BUILDNUM_POSTGIS/<build-number>/g" "$X"
   sed -i '' "s/POSTGIS_MAJOR_VERSION/<postgis-major>/g" "$X"
   sed -i '' 's|staging/osx|osx|g; s|\.\./resources|osx/resources|g; s|i18n/|osx/i18n/|g' "$X"
   ```

3. Build the project with InstallBuilder for `osx`, with the staging root as
   the working directory, to produce the installer `.app`.
4. The `.app` needs the privilege-elevation applet that runs as root. Build
   the project a second time from a copy of `installer.xml` with
   `<requireInstallationByRootUser>${admin_rights}</requireInstallationByRootUser>`
   changed to `...>1<...`, and copy that app's
   `Contents/MacOS/PostGIS_PG<pg-major>` over the same file in the first app.
5. Replace `Contents/MacOS/installbuilder.sh` in the app with
   `resources/extract_installbuilder.osx`, with `@@PROJECTNAME@@` replaced by
   `PostGIS_PG<pg-major>`, and make it executable.
6. Name the app `postgis-<version>-osx.app` and zip it:

   ```
   ditto -c -k --keepParent postgis-<version>-osx.app postgis-<version>-osx.zip
   ```

The installer needs an existing PostgreSQL installation. It reads
`/etc/postgres-reg.ini` to find it, installs the PostGIS modules under that
PostgreSQL's `lib/postgresql`, and creates `PostGIS/uninstall-postgis.app` in
the PostgreSQL folder.

## Testing

The workflow installs the zip on a PostgreSQL server (macOS 15, 15 Intel, 26 and
Xcode 27 runners) and checks that:

- the install does not change any server library, and the libraries the
  PostGIS module links all resolve (`otool`);
- the extensions create and `postgis_full_version()` shows the built version;
- the PostGIS SQL regression tests run (informational for now, the build does
  not fail on them);
- uninstalling PostGIS leaves the server libraries unchanged and the server
  running.

## Signing and notarization

The workflow signs the binaries and libraries with EDB's Developer ID
certificate, and signs and notarizes the installer app with Apple.
