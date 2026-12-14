# Changelog

<!--
## [X.Y-Z] - YYYY-MM-DD

- **Security:**
- **Enhancement:**
- **Fix:**
- **Changed:**
- **Dependencies:**
  - Updated `package` to `version`
-->

## [18.7-3] (macOS) - 2026-12-14

- **Dependencies:**
  - Updated `curl` to `8.24.0` (security fixes)

## [18.7-4] (Windows) - 2026-12-09

- **Changed:**
  - Updated `pldebugger` to `1.11` (security fixes)
- **Dependencies:**
  - Updated `curl` to `8.24.0` (security fixes)
  
## [18.7-3] (Windows) / [18.7-2] (macOS) - 2026-12-04

- **Dependencies:**
  - Updated `zstd` to `1.6.0` (security fixes)
  - Updated `openssl` to `3.5.10` (security fixes)
  - Update `expat` to `2.11.0` (security fixes)

## [18.7-2] - 2026-11-19

- **Fix:** Windows: Reverted installer post-install step that deleted `libwinpthread-1.dll` from `bin\`. This DLL is also shipped and required by PostGIS. Deleting it broke the PostGIS dependency. Fixed by no longer removing the DLL from `bin\`.

## [18.7-1] - 2026-11-12

- **Fix:** Windows: decoupled `gettext` and `iconv` dependencies ([#743](https://github.com/EnterpriseDB/edb-installers/issues/743), [#754](https://github.com/EnterpriseDB/edb-installers/issues/754)):
  - `iconv` and `gettext` are now built from unmodified upstream source and packaged as standalone components. `gettext` now uses native Win32 threading, which removes its dependency on `libwinpthread-1.dll`.
  - Removed the obsolete `libwinpthread-1.dll`; when upgrading with the Windows installer, the old copy is deleted from the server `bin` directory.
  - Updated third-party license files: `gettext` and `libiconv` are now listed under LGPL v3, and `gettext` is also listed under the 3-clause BSD license to reflect its dual license.
- **Fix:** Windows: binaries are now code signed. `bin\*.exe` (including `postgres.exe`, `psql.exe`, etc.), `bin\*.dll` and `lib\*.dll` files are now signed. The `.ps1` and `.exe` files in the server folder are signed as well ([#713](https://github.com/EnterpriseDB/edb-installers/issues/713), [#720](https://github.com/EnterpriseDB/edb-installers/issues/720), [#731](https://github.com/EnterpriseDB/edb-installers/issues/731), [#758](https://github.com/EnterpriseDB/edb-installers/issues/758)).
- **Dependencies:**
  - Updated `pgAdmin4` to `9.19`
  - Updated `lz4` to `1.11.1`
  - Updated `zlib` to `1.4` (security fixes)
  - Updated `curl` to `8.23.0`
  - Updated `wxwidgets` to `3.2.12` (Windows)
  - Updated `krb5` to `1.22.3` (macOS)

## [18.6-5] - 2026-10-01

- **Dependencies:**
  - Updated `pgAdmin4` to `9.18`
  - Updated `openssl` to `3.5.9`

## [18.6-4] - 2026-09-18

- **Dependencies:**
  - Updated `curl` to `8.22.0`
  - Updated `libxml2` to `2.15.4`

## [18.6-3] - 2026-09-01

- **Dependencies:**
  - Updated OpenSSL DLLs to `3.5.8` in `pgAdmin 4\runtime` (Windows)

## [18.6-2] - 2026-08-31

- **Dependencies:**
  - Updated `openssl` to `3.5.8`

## [18.6-1] - 2026-08-13

- **Dependencies:**
  - Updated `pgAdmin4` to `9.17`
  - Updated `wxwidgets` to `3.2.11`
  - Updated `curl` to `8.21.0`
  - Updated `libiconv` to `1.19`

## [18.4-2] - 2026-06-11

- **Dependencies:**
  - Updated `openssl` to `3.5.7`

## [18.4-1] - 2026-05-14

- **Fix:** Updated the Windows packages to include all missing license files in standalone binary archives ([#553](https://github.com/EnterpriseDB/edb-installers/issues/553)).
- **Dependencies:**
  - Updated `pgAdmin4` to `9.15`
  - Updated `libxml2` to `2.15.3`
  - Updated `wxwidgets` to `3.2.10`
  - Updated `curl` to `8.20.0` (Windows)
  - Updated `libiconv` to `1.19` (macOS)
  - Updated `e2fsprogs` to `1.47.4` (macOS)
  - Updated `expat` to `2.8.0` (macOS)

## [18.3-5] - 2026-04-30

- **Dependencies:**
  - Updated `curl` to `8.20.0` (macOS)

## [18.3-3] (Windows) / [18.3-4] (macOS) - 2026-04-15

- **Dependencies:**
  - Updated `pgAdmin4` to `9.14`
  - Updated `openssl` to `3.5.6`
  - Updated `curl` to `8.19.0` (Windows)
  - Updated `libpng` to `1.6.57` (macOS)

## [18.3-3] - 2026-03-23

- **Dependencies:**
  - Updated `curl` to `8.19.0` (macOS)

## [18.3-2] - 2026-03-06

- **Dependencies:**
  - Updated `libxml2` to `2.15.2`

## [18.3-1] - 2026-02-26

- **Fix:** Prioritize local bin directory for database initialization while executing initdb.exe. Modified initcluster.ps1 to create a controlled execution environment by adding the local $InstallDir\bin folder to the start of the PATH variable. This changes the search priority to ensure initdb.exe finds the matching latest version postgres.exe and avoids version mismatch errors from legacy system files ([#407](https://github.com/EnterpriseDB/edb-installers/issues/407), [#531](https://github.com/EnterpriseDB/edb-installers/issues/531)).
- **Dependencies:**
  - Updated `zlib` to `1.3.2`

## [18.2-1] - 2026-02-12

- **Fix:** Digitally signed getlocales.ps1 and inicluster.ps1 to resolve PowerShell execution policy errors (UnauthorizedAccess) during PostgreSQL installation on Windows machines ([#438](https://github.com/EnterpriseDB/edb-installers/issues/438), [#452](https://github.com/EnterpriseDB/edb-installers/issues/452), [#459](https://github.com/EnterpriseDB/edb-installers/issues/459), [#488](https://github.com/EnterpriseDB/edb-installers/issues/488)).
- **Dependencies:**
  - Updated `pgAdmin4` to `9.12`
  - Updated `libpng` to `1.6.55` (macOS)
  - Updated `openssl` to `3.5.5` (macOS)
  - Updated `wxwidgets` to `3.2.9` (macOS)

## [18.1-3] - 2026-02-09

- **Fix:** Updated the installer to detect the --extract-only command line switch to resolve an issue where unnecessary registry entries were being created in the Windows Uninstall list during extraction ([#405](https://github.com/EnterpriseDB/edb-installers/issues/405)).
- **Dependencies:**
  - Updated `openssl` to `3.5.5` (Windows)
  - Updated `wxwidgets` to `3.2.9` (Windows)

## [18.1-2] - 2025-12-12

- **Dependencies:**
  - Updated `pgAdmin4` to `9.11`
  - Updated `libxslt` to `1.1.45`
  - Updated `libxml2` to `2.15.1`

## [18.1-1] - 2025-11-13

- **Fix:** Updated dependency checks to ensure the latest required VCRedist package is correctly identified and installed, even if an older version is present on the user's system ([#407](https://github.com/EnterpriseDB/edb-installers/issues/407)).
- **Dependencies:**
  - Updated `pgAdmin4` to `9.9`
  - Updated `libxslt` to `1.1.43-2`. This includes security patch CVE-2025-7424, which addresses a type confusion vulnerability in xmlNode.psvi when handling stylesheet and source nodes.
  - Updated `curl` to `8.17.0` (macOS)
  - Updated `pcre` to `10.47` (macOS)
  - Updated `libedit` to `20251016-3.1` (macOS)

## [18.0-2] - 2025-10-08

- **Fix:** Restored CFLAGS flag to re-enable Universal Binary (arm64/x86_64) support in macOS ([#409](https://github.com/EnterpriseDB/edb-installers/issues/409)).
- **Dependencies:**
  - Updated `openssl` to `3.5.4`
  - Updated `expat` to `2.7.3` (macOS)

## [18.0-1] - 2025-09-25

- **Dependencies:**
  - Updated `pgAdmin4` to `9.8`
  - Updated `openssl` to `3.5.3`
  - Updated `curl` to `8.16.0`
  - Updated `expat` to `2.7.2` (macOS)
  - Updated `libxml2` to `2.14.6` (macOS)
  - Updated `libxml2` to `2.13.9` (Windows)

## [18rc1] - 2025-09-04

- **Dependencies:**
  - Updated `pgAdmin4` to `9.7`
  - Updated `gettext` to `0.26` (macOS)
  - Updated `pcre2` to `10.46` (macOS)
  - Updated `krb5` to `1.22.1` (macOS)

## [18beta3] - 2025-08-14

- **Fix:** Improvements in DoCmd function in initcluster script ([#347](https://github.com/EnterpriseDB/edb-installers/issues/347)).
- **Fix:** Use call operator to run icacls.exe in the initcluster.ps1 ([#332](https://github.com/EnterpriseDB/edb-installers/issues/332)).
- **Fix:** Update initcluster.ps1 to convert "English, <Country> with English_<Country>" before passing to initdb.exe.
- **Dependencies:**
  - Updated `pgAdmin4` to `9.6`
  - Updated `curl` to `8.15.0`
  - Updated `openssl` to `3.5.2`
  - Updated `libpng2` to `1.6.50` (macOS)
  - Updated `e2fsprogs` to `1.47.3` (macOS)
  - Updated `libxml2` to `2.14.5` (macOS)
  - Updated `libxml2` to `2.13.8-2` (Windows). This includes security patches/commits from HEAD of 2.13 (up to a489aca8) to 2.13.8.
