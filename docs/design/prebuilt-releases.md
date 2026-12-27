# Prebuilt releases of ScummVM with the EMI font fix

Status: draft, awaiting approval. No code written yet.

## Intent

Replace the build-from-source steps in `BUILD.md` with downloadable, ready-to-run
builds for the author and a few friends. Windows (x64) and macOS (Apple Silicon
only). No toolchain, no clone, no compile on the user's machine.

## Chosen approach

A GitHub Actions workflow on the fork `DenisShleif/scummvm` builds both
platforms and attaches the results to a GitHub Release. Cost: free (public
repo, standard runners).

### Trigger
- Push of a tag matching `emi-*` (for example `emi-1`), plus manual
  `workflow_dispatch` for test runs.
- Tag pushes create or update a Release and upload the zips. Manual runs only
  upload workflow artifacts.

### Windows job (`windows-latest`, MSYS2 MINGW64)
1. Install the same packages as `BUILD.md` step 2 via `msys2/setup-msys2`.
2. `./configure --disable-all-engines --enable-engine=grim,monkey4`, then `make`.
3. Check `ENABLE_MONKEY4 = 1` in `config.mk` and `MP3` in `--version`. Fail the
   job otherwise.
4. Strip `scummvm.exe`. Copy the DLLs listed by `ldd`, plus `SDL3.dll` (loaded at
   run time, so `ldd` misses it), plus `dists/engine-data/monkey4-patch.m4b` and
   the theme and font data files from `dists/engine-data`.
5. Zip as `scummvm-emi-windows-x64.zip`.

User flow: unzip, right-click `scummvm.exe`, Send to > Desktop (create
shortcut). Choose Escape from Monkey Island in the launcher.

### macOS job (`macos-14`, Apple Silicon)
1. `brew install sdl2 mad freetype libpng jpeg-turbo` (as in `BUILD.md`).
2. Configure with the same engine flags and Homebrew prefixes, then `make`.
3. Same `ENABLE_MONKEY4` and `MP3` checks.
4. Build the `.app` with ScummVM's own `make bundle`, which copies the
   themes and fonts into the app. It bundles dynamic libraries as well, via
   the existing macOS bundle rules. Verify with `otool -L` that nothing points
   at `/opt/homebrew`. If anything does, bundle with `dylibbundler`.
   SDL3 is loaded at run time by `sdl2-compat`, so it must be copied in
   explicitly.
5. Ad-hoc sign with `codesign --force --deep -s -`, since Apple Silicon refuses
   fully unsigned binaries. Add `monkey4-patch.m4b` to the bundle.
6. Zip as `scummvm-emi-macos-arm64.zip` using `ditto -c -k --keepParent`, which
   preserves bundle metadata.

User flow: unzip, drag `ScummVM.app` to Applications, launch it from there. The
first launch needs right-click > Open because the app is not notarized. Running
`xattr -dr com.apple.quarantine /Applications/ScummVM.app` also works.

### Documentation
- Remove `BUILD.md`, as requested. Replace it with a short `docs/EMI-INSTALL.md`
  covering download, unzip, shortcut, adding the game folder, and the
  right-click > Open step.
- Keep the useful troubleshooting items (renderer, target name, game folder
  must contain `artAll.m4b`) in that file.

## Alternatives considered
- **Official ScummVM install plus a patched engine plugin.** Small download, but
  the plugin must match the official build's exact version and ABI. Fragile.
- **Wait for PR #7905 to merge, then use the official daily build.** The easiest
  option for users. The timeline is not under our control. The release zips can
  be dropped once it merges.
- **Keep building from source with caches.** Does not remove the toolchain
  install, which is the main cost.

## Affected files
- New: `.github/workflows/emi-release.yml`
- New: `docs/EMI-INSTALL.md`
- Removed: `BUILD.md`
- Existing `.github/workflows/ci.yml` is not touched.

That is 3 files, so no extra approval is needed under the 3-file rule.

## Risks and open items
- macOS bundling of SDL3 and `libmad` is the least certain part. It is solved by
  inspecting `otool -L` on the CI output and iterating.
- The fork's `ci.yml` also runs on pushes. Not changed, but its runs may be noisy.
- Ad-hoc signing means Gatekeeper warns on first launch. Acceptable for friends.
- The branch is based on upstream master. Each new upstream version needs a
  re-tag to refresh the builds.
- Confirm whether to delete `BUILD.md` outright or keep it in git history only.
  This note assumes it is deleted.

## Test plan
1. Run the workflow by hand with `workflow_dispatch`, then download both artifacts.
2. Windows, on a machine or user profile without MSYS2 in `PATH`: unzip, double-click
   `scummvm.exe`, check there are no missing-DLL errors. Add EMI, launch it and
   confirm the launcher theme looks right.
3. macOS: unzip, move to Applications, right-click > Open, add EMI, launch it.
   Run `otool -L` to confirm no Homebrew paths remain.
4. In both, play the Otis and Carla scene ("Ahoy there, fellow ") and confirm
   there is no `setPixel` assertion.
5. Tag `emi-1`, confirm the Release shows both zips and that the download links work.

## Changes made during implementation
- Both platforms build with `--prefer-sdl3`, so SDL3 is linked directly. This
  removes the sdl2-compat runtime-load problem and lets `dylibbundler` find it.
- `make bundle` cannot be used on macOS. It needs static libraries that Homebrew
  does not ship. A new script, `dists/emi/package-macos.sh`, assembles the
  `.app` from the normal dynamic build instead. Tested locally: 38 MB, no
  Homebrew paths, ad-hoc signed, `--version` runs.
- Affected files are now 4: the workflow, `docs/EMI-INSTALL.md`,
  `dists/emi/package-macos.sh` and the removal of `BUILD.md`. `BUILD.md` was
  never tracked by git (the `/build*` rule in `.gitignore` matches it on a
  case-insensitive filesystem), so it is left on disk and not part of any commit.
- `docs/EMI-INSTALL.md` was dropped. The only install guide is `dists/emi/INSTALL.md`,
  which covers both ScummVM builds and all games and is shipped in the EMI zips.
  To publish a build, push a tag: `git tag emi-N && git push origin emi-N`.
- `INSTALL.md` is no longer shipped inside the release zips. It is shared once,
  alongside the game zips. `dists/emi/INSTALL.md` is the master copy.
