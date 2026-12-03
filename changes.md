# PostgreSQL installer release 18.7-3 (2026-12-04)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `zstd` to version `1.6.0` (security fixes)
    - Update `openssl` version to `3.5.10` (security fixes)
      
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.7-2 (2026-11-19)
## Changes 🛠️
## Bug Fixes 🐛
- **Fix:** - Windows: Reverted installer post-install step that deleted `libwinpthread-1.dll` from `bin\`. This DLL is also shipped and required by PostGIS. Deleting it broke the PostGIS dependency. Fixed by no longer removing the DLL from `bin\`.
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.7-1 (2026-11-12)
## Changes 🛠️
- Update `pgAdmin4` to version `9.19`
  
- **Dependencies (macOS & Windows)**
    - Update `lz4` to version `1.11.1`
    - Update `zlib` to version `1.4` (security fixes)
    - Update `curl` to version `8.23.0`
 
- **Additional dependencies (Windows)**
    - Update `wxwidgets` to version `3.2.12`
 
- **Additional dependencies (macOS)**
  - Update `krb5` to version `1.22.3`

## Bug Fixes 🐛
- **Fix:** Windows: decoupled gettext and iconv dependencies (Issues [#743](https://github.com/EnterpriseDB/edb-installers/issues/743), [#754](https://github.com/EnterpriseDB/edb-installers/issues/754))
    - `iconv` and `gettext` are now built from unmodified upstream source and packaged as standalone components. gettext now uses native Win32 threading, which removes its dependency on `libwinpthread-1.dll`
    - Removed the obsolete `libwinpthread-1.dll`; when upgrading with the Windows installer, the old copy is deleted from the server `bin` directory
    - Updated third-party license files: gettext and libiconv are now listed under LGPL v3, and gettext is also listed under the 3-clause BSD license to reflect its dual license
- **Fix:** Windows: binaries are now code signed. `bin\*.exe` (including `postgres.exe`, `psql.exe`, etc.), `bin\*.dll` and `lib\*.dll` files are now signed. The `.ps1` and `.exe` files in the server folder are signed as well (Issues [#713](https://github.com/EnterpriseDB/edb-installers/issues/713), [#720](https://github.com/EnterpriseDB/edb-installers/issues/720), [#731](https://github.com/EnterpriseDB/edb-installers/issues/731), [#758](https://github.com/EnterpriseDB/edb-installers/issues/758))
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.6-5 (2026-10-01)
## Changes 🛠️
- Update `pgAdmin4` to version `9.18`

- **Dependencies (macOS & Windows)**
    - Update `openssl` version to `3.5.9`
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.6-4 (2026-09-18)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `curl` to version `8.22.0`
    - Update `libxml2` to version `2.15.4`
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.6-3 (2026-09-01)
## Changes 🛠️
- **Dependencies (Windows)**
    - Update OpenSSL DLLs with version `3.5.8` in pgAdmin 4\runtime
-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.6-2 (2026-08-31)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `openssl` version to `3.5.8`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.6-1 (2026-08-13)
## Changes 🛠️
- Update `pgAdmin4` to version `9.17`

- **Dependencies (macOS & Windows)**
    - Update `wxwidgets` to version `3.2.11`
    - Update `curl` to version `8.21.0`
    - Update `libiconv` to version `1.19`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.4-2 (2026-06-11)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `openssl` version to `3.5.7`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.4-1 (2026-05-14)
## Changes 🛠️
- Update `pgAdmin4` to version `9.15`

- **Dependencies (macOS & Windows)**
    - Update `libxml2` to version `2.15.3`
    - Update `wxwidgets` to version `3.2.10`
 
- **Dependencies (Windows)**
    - Update `curl` to version `8.20.0` 

- **Dependencies (macOS)**
    - Update `libiconv` to version `1.19`
    - Update `e2fsprogs` to version `1.47.4`
    - Update `expat` to version `2.8.0`
       
## Bug Fixes 🐛
- **Fix:** Updated the Windows packages to include all missing license files in standalone binary archives. (Issue #553)

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.3-5 (2026-04-30)
## Changes 🛠️

- **Dependencies (macOS)**
    - Update `curl` to version `8.20.0`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.3-3 (windows) & 18.3-4 (macOS) (2026-04-15)
## Changes 🛠️
- Update `pgAdmin4` to version `9.14`

- **Dependencies (macOS & Windows)**
    - Update `openssl` version to `3.5.6`

- **Dependencies (Windows)**
    - Update `curl` to version `8.19.0` 

- **Dependencies (macOS)**
    - Update `libpng` to version `1.6.57`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.3-3 (2026-03-23)
## Changes 🛠️

- **Dependencies (macOS)**
    - Update `curl` to version `8.19.0`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.3-2 (2026-03-06)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `libxml2` version to `2.15.2`

-------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.3-1 (2026-02-26)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `zlib` version to `1.3.2`
 
## Bug Fixes 🐛
- **Fix:** Prioritize local bin directory for database initialization while executing initdb.exe, Modified initcluster.ps1 to create a controlled execution environment by adding the local $InstallDir\bin folder to the start of the PATH variable. This changes the search priority to ensure initdb.exe finds the matching latest version postgres.exe and avoids version mismatch errors from legacy system files. (Issue #407) (Issue #531)
        
--------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.2-1 (2026-02-12)
## Changes 🛠️
- Update `pgAdmin4` to version `9.12`
  
- **Dependencies (macOS)**
    - Update `libpng` to version `1.6.55`
    - Update `openssl` to version `3.5.5`
    - Update `wxwidgets` to version `3.2.9`
 
## Bug Fixes 🐛
- **Fix:** Digitally signed getlocales.ps1 and inicluster.ps1 to resolve PowerShell execution policy errors (UnauthorizedAccess) during PostgreSQL installation on windows machine. (Issue #438) (Issue #452) (Issue #459) (Issue #488)
        
--------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.1-3 (2026-02-09)
## Changes 🛠️

- **Dependencies (Windows)**
    - Update `openssl` to version `3.5.5`
    - Update `wxwidgets` to version `3.2.9`

## Bug Fixes 🐛
- **Fix:** Updated the installer to detect the --extract-only command line switch to resolve an issue where unnecessary registry entries were being created in the Windows Uninstall list during extraction (Issue #405)

---------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.1-2 (2025-12-12)
## Changes 🛠️
- Update `pgAdmin4` to version `9.11`

- **Dependencies (macOS & Windows)**
    - Update `libxslt` to version `1.1.45`
    - Update `libxml2` to version `2.15.1`

---------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.1-1 (2025-11-13)
## Changes 🛠️
- Update `pgAdmin4` to version `9.9`

- **Dependencies (macOS & Windows)**
    - Update `libxslt` to version `1.1.43-2`.
    This includes security patch CVE-2025-7424, which addresses a type confusion vulnerability in xmlNode.psvi when handling stylesheet and source nodes.
  
- **Additional dependencies (macOS)**
    - Update `curl` to version `8.17.0`
    - Update `pcre` to version `10.47`
    - Update `libedit` to version `20251016-3.1`

## Bug Fixes 🐛
- **Fix:** Updated dependency checks to ensure the latest required VCRedist package is correctly identified and installed, even if an older version is present on the user's     system. (Issue #407)

----------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.0-2 (2025-10-08)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `openssl` to version `3.5.4`

- **Additional dependencies (macOS)**
    - Update `expat` to version `2.7.3`
 
## Bug Fixes 🐛
- **Fix:** Restored CFLAGS flag to re-enable Universal Binary (arm64/x86_64) support in MacOS. (Issue #409)

----------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18.0-1 (2025-09-25)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `pgAdmin4` to version `9.8`
    - Update `openssl` to version `3.5.3`
    - Update `curl` to version `8.16.0`
 
- **Additional dependencies (macOS)**
    - Update `expat` to version `2.7.2`
    - Update `libxml2` to version `2.14.6`
 
- **Additional dependencies (Windows)**
    - Update `libxml2` to version `2.13.9`

----------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18rc1 (2025-09-04)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `pgAdmin4` to version `9.7`
 
- **Additional dependencies (macOS)**
    - Update `gettext` to version `0.26`
    - Update `pcre2` to version `10.46`
    - Update `krb5` to version `1.22.1`      

----------------------------------------------------------------------------------------------------------------------------------

# PostgreSQL installer release 18beta3 (2025-08-14)
## Changes 🛠️
- **Dependencies (macOS & Windows)**
    - Update `pgAdmin4` to version `9.6`
    - Update `curl` to version `8.15.0`
    - Update `openssl` to version `3.5.2`
 
- **Additional dependencies (macOS)**
    - Update `libpng2` to version `1.6.50`
    - Update `e2fsprogs` to version `1.47.3`
    - Update `libxml2` to version `2.14.5`
 
- **Additional dependencies (Windows)**
    - Update `libxml2` to version `2.13.8-2`. This includes security patches/commits from HEAD of 2.13 (Upto a489aca8) to 2.13.8

## Bug Fixes 🐛
- **Fix:** Improvements in DoCmd function in initcluster script (Issue #347)
- **Fix:** Use call operator to run icacls.exe in the initcluster.ps1 (Issue #332)
- **Fix:** Update initcluster.ps1 to convert "English, <Country> with English_<Country>" before passing to initdb.exe
