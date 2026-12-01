#!/bin/bash
#
# Assemble the macOS InstallBuilder staging tree for PostGIS in $STAGE:
# the PostGIS tree (modules, tools, docs and bundled dependency libraries)
# from a `make install DESTDIR` build, plus the installer scripts and project.
#
# Expects STAGE, BUILD_STAGE, DEP_PREFIX, PGSQL and POSTGIS_VERSION in the environment,
# the PostGIS source in ./postgis-$POSTGIS_VERSION and this repository in
# ./packaging-config.

set -xe

SRC="$PWD/postgis-$POSTGIS_VERSION"
PGIS="$STAGE/PostGIS"
rm -rf "$STAGE"; mkdir -p "$PGIS"/{bin,lib/postgresql,share,doc/postgis,man,utils}

# Modules and data
[ -d "$BUILD_STAGE/lib/postgresql" ] || { echo "ERROR: no lib/postgresql under DESTDIR"; exit 1; }
cp -pR "$BUILD_STAGE/lib/postgresql/." "$PGIS/lib/postgresql/"
[ -d "$BUILD_STAGE/share" ] || { echo "ERROR: no share under DESTDIR"; exit 1; }
cp -pR "$BUILD_STAGE/share/." "$PGIS/share/"

# Command line tools
for b in shp2pgsql pgsql2shp; do
  f="$(find "$BUILD_STAGE" -type f -name "$b" | head -1)"
  [ -n "$f" ] || { echo "ERROR: $b not installed"; exit 1; }
  cp -p "$(dirname "$f")"/* "$PGIS/bin/"
done

# Docs and utilities
# only the rendered images; static ones are symlinks and the dir also holds the generator build
mkdir -p "$PGIS/doc/postgis/images"
find "$SRC/doc/html/images" -maxdepth 1 \( -name '*.png' -o -name '*.gif' \) -exec cp -pL {} "$PGIS/doc/postgis/images/" \;
# 3.6+ names it postgis-en.html
HTML="$SRC/doc/html/postgis-en.html"; [ -f "$HTML" ] || HTML="$SRC/doc/html/postgis.html"
cp -p "$HTML" "$PGIS/doc/postgis/postgis.html"
cp -p "$SRC/doc/html/style.css" "$PGIS/doc/postgis/" || echo "WARNING: doc/html/style.css not found"
PDF=""
for f in "$SRC"/doc/postgis-${POSTGIS_VERSION}*.pdf; do [ -f "$f" ] && PDF="$f" && break; done
if [ -n "$PDF" ]; then cp -p "$PDF" "$PGIS/doc/postgis/"; else echo "WARNING: PostGIS pdf not found in doc/"; fi
cp -pR "$SRC/doc/man" "$PGIS/"
cp "$SRC"/utils/*.pl "$PGIS/utils/"

# Runtime libraries: what the modules and tools link, except the ones the
# PostgreSQL server already ships. They live in the same lib dir, so PostGIS
# must not overwrite them: its uninstaller would delete them. "Ships" is read
# from the server itself ($PGSQL/lib), so there is no list to keep up to date.
# A library the server lacks (libcurl on PG15-17) is bundled; the installer
# installs it only if it is still absent (see installer.xml).
SEEN="$(mktemp)"

link_deps() {  # <mach-o file>: copy every library it links, and theirs
  while read -r dep; do
    case "$dep" in /usr/lib/*|/System/*) continue ;; esac
    copy_dep "$(basename "$dep")" "$(basename "$1")"
  done < <(otool -L "$1" | awk '/^\t/{print $1}')
}

copy_dep() {  # <library name> <linked from>
  local name="$1" f="" t
  [ "$name" = "$2" ] && return
  grep -qx "$name" "$SEEN" && return
  echo "$name" >> "$SEEN"
  [ -e "$PGSQL/lib/$name" ] && return   # the server already ships it
  for d in "$DEP_PREFIX/lib" "$DEP_PREFIX/boost/lib"; do
    [ -e "$d/$name" ] && { f="$d/$name"; break; }
  done
  [ -n "$f" ] || { echo "ERROR: $name (linked from $2) is not in $DEP_PREFIX"; exit 1; }
  while :; do
    cp -pR "$f" "$PGIS/lib/"
    [ -L "$f" ] || break
    t="$(readlink "$f")"
    case "$t" in /*) f="$t" ;; *) f="$(dirname "$f")/$t" ;; esac
    echo "$(basename "$f")" >> "$SEEN"
  done
  link_deps "$f"
}

for f in "$PGIS"/bin/* "$PGIS"/lib/postgresql/*; do
  file "$f" | grep -q Mach-O && link_deps "$f"
done
rm -f "$SEEN"

# Keep the symlinks of the bundled libraries (libgeos_c.dylib -> libgeos_c.1.dylib ->
# libgeos_c.1.20.5.dylib), as the server does. The binaries link the versioned file
# names, so only the real files are needed to run, but the links cost nothing and
# keep the layout like the dependency packages (for example for -lgeos_c).
# A link is kept only if the file it ends at was bundled, and never under a name
# the server already ships.
for d in "$DEP_PREFIX/lib" "$DEP_PREFIX/boost/lib"; do
  for l in "$d"/*.dylib; do
    [ -L "$l" ] || continue
    n="$(basename "$l")"
    [ -e "$PGSQL/lib/$n" ] && continue
    [ -e "$PGIS/lib/$n" ] && continue
    t="$l"
    while [ -L "$t" ]; do
      r="$(readlink "$t")"
      case "$r" in /*) t="$r" ;; *) t="$(dirname "$t")/$r" ;; esac
    done
    [ -f "$PGIS/lib/$(basename "$t")" ] && cp -pR "$l" "$PGIS/lib/"
  done
done

cp -pR "$DEP_PREFIX/share/proj" "$PGIS/share/"
cp -pR "$DEP_PREFIX/share/gdal" "$PGIS/share/"

# ---------------------------------------------------------------------------
# Installer scripts and project
# ---------------------------------------------------------------------------
PK=packaging-config/PostGIS

mkdir -p "$STAGE/installer/PostGIS" "$STAGE/scripts/images" "$STAGE/i18n" "$STAGE/resources"

cp "$PK/scripts/osx/createshortcuts.sh" "$STAGE/installer/PostGIS/createshortcuts.sh"
chmod ugo+x "$STAGE/installer/PostGIS/createshortcuts.sh"

cp -p "$PK/scripts/osx/pg-launchPostGISDocs.applescript.in" "$STAGE/scripts/pg-launchPostGISDocs.applescript"
cp -p "$PK/resources/pg-launchPostGISDocs.icns" "$STAGE/scripts/images/"

cp "$PK/i18n/en.lng" "$STAGE/i18n/"
cp packaging-config/resources/pg-side.png "$STAGE/resources/"

# InstallBuilder project file (templated by the workflow's Pre-installer step)
cp "$PK/installer.xml.in" "$STAGE/installer.xml"

chmod -R ugo+rX "$STAGE"
