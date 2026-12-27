# Installing the games

Extract every game zip into one folder, such as `scummvm_games`:

```
scummvm_games/
  dig/  indy-atlantis/  indy-lastcrusade/  loom/
  monkey1/  monkey2/  monkey3/  monkey4/  monkey5/
  INSTALL.md
```

You install two copies of ScummVM:

- **ScummVM** (official) plays every game except Escape from Monkey Island.
- **ScummVM EMI** (our build) plays Escape from Monkey Island (`monkey4`). It has
  the fix for the crash on text that ends in a space.

`monkey5` (Tales of Monkey Island) is not supported by ScummVM. It holds Windows
installers. Run them on a Windows PC.

## 1. Install ScummVM

Download it from https://www.scummvm.org/downloads/.

- **Windows:** Run the installer.
- **macOS:** Open the `.dmg` and drag `ScummVM.app` into **Applications**.

## 2. Install ScummVM EMI

Download the zip for your system from
https://github.com/DenisShleif/scummvm/releases.

**Windows:**
1. Extract `scummvm-emi-windows-x64.zip`.
2. Rename the folder to `ScummVM-EMI` and move it to `C:\Games`.
3. Right-click `scummvm.exe`, choose **Send to > Desktop (create shortcut)**, and
   rename the shortcut to **ScummVM EMI**.

**macOS (Apple Silicon):**
1. Extract `scummvm-emi-macos-arm64.zip`.
2. Rename `ScummVM.app` to `ScummVM EMI.app`.
3. Drag it into **Applications**.
4. Open Terminal and run:
   ```bash
   xattr -dr com.apple.quarantine "/Applications/ScummVM EMI.app"
   ```

Both copies share one settings file, so a game you add in one appears in the
other.

## 3. Add the Escape from Monkey Island update

1. Download https://downloads.scummvm.org/frs/extras/patches/MonkeyUpdate.exe.
2. Move `MonkeyUpdate.exe` into the `monkey4` folder. Do not run it. ScummVM
   reads it from there.

## 4. Add the games

1. Start **ScummVM**.
2. Hold **Shift** and click **Mass Add...**.
3. Choose the `scummvm_games` folder and click **Choose**.

## 5. Set the extra path for The Secret of Monkey Island

1. Select **The Secret of Monkey Island** and click **Edit Game...**.
2. Open the **Paths** tab.
3. Next to **Extra Path**, click **Choose...** and select `monkey1/cd_music_flac`.
4. Click **OK**.

Without this the game has no music.

## 6. Play

Start every game from **ScummVM**, except Escape from Monkey Island. Start that
one from **ScummVM EMI**.

If Escape from Monkey Island crashes at startup, select it, click
**Edit Game...**, open the **Graphics** tab, and set the renderer to
**Software renderer**.
