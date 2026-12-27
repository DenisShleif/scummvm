# Installing the games

This guide covers installing ScummVM and the game files. Each game has its own zip. Extract
every zip you want **into the same folder**, so you end up with:

```
scummvm_games/
  dig/  indy-atlantis/  indy-lastcrusade/  loom/
  monkey1/  monkey2/  monkey3/  monkey4/  monkey5/
  INSTALL.md
```

| Folder | Game | Runs in |
|---|---|---|
| `monkey1` | The Secret of Monkey Island (Special Edition files) | either ScummVM |
| `monkey2` | Monkey Island 2: LeChuck's Revenge | either ScummVM |
| `monkey3` | The Curse of Monkey Island | either ScummVM |
| `monkey4` | Escape from Monkey Island | **ScummVM EMI** (has the crash fix) |
| `monkey5` | Tales of Monkey Island | Windows only. ScummVM does not support it. |
| `dig` | The Dig | either ScummVM |
| `indy-atlantis` | Indiana Jones and the Fate of Atlantis | either ScummVM |
| `indy-lastcrusade` | Indiana Jones and the Last Crusade | either ScummVM |
| `loom` | Loom | either ScummVM |

`monkey5` contains Windows installers. Run them on a Windows PC to install the
game. ScummVM is not involved.

## 1. Install two copies of ScummVM

You need both. Name them so you can tell them apart.

- **ScummVM** is the official release. Use it for every game except Escape from
  Monkey Island.
- **ScummVM EMI** is our build with the fix for the Escape from Monkey Island
  crash. It only contains the Monkey Island 4 engine.

### Official ScummVM

Download it from https://www.scummvm.org/downloads/ and install it as usual.

- **Windows:** Run the installer. It creates a **ScummVM** shortcut.
- **macOS:** Open the `.dmg` and drag `ScummVM.app` into **Applications**.

### ScummVM EMI (our build)

Download the zip for your system from
https://github.com/DenisShleif/scummvm/releases and extract it.

- **Windows:** Extract `scummvm-emi-windows-x64.zip` and rename the folder to
  `ScummVM-EMI`. Put it somewhere permanent, such as `C:\Games\ScummVM-EMI`.
  Right-click `scummvm.exe`, choose **Send to > Desktop (create shortcut)**, and
  rename the shortcut to **ScummVM EMI**.
- **macOS (Apple Silicon):** Extract `scummvm-emi-macos-arm64.zip`. Rename
  `ScummVM.app` to **`ScummVM EMI.app`** *before* dragging it into
  **Applications**. Otherwise it replaces the official app.
  The first time, right-click it and choose **Open**. If macOS still blocks it,
  run this in Terminal:
  ```bash
  xattr -dr com.apple.quarantine "/Applications/ScummVM EMI.app"
  ```

Both copies share one settings file, so a game you add in one shows up in the
other.

## 2. Add the games

1. Start **ScummVM** and click **Add Game...**.
2. To add everything at once, hold **Shift** and click **Mass Add...** instead.
   Choose the `scummvm_games` folder. ScummVM searches the subfolders and adds
   each game it finds.
3. To add one game, choose its folder (for example `loom`). If ScummVM does not
   detect it, choose the folder inside it (for example `loom/LOOM`).

Start Escape from Monkey Island from **ScummVM EMI**. If it crashes at startup,
select the game, click **Edit Game...**, open the **Graphics** tab, and set the
renderer to **Software renderer**.

## 3. The Secret of Monkey Island (monkey1): set the extra path

This game needs an **Extra Path** for its CD music. Without it the game has no
music.

1. In ScummVM, select **The Secret of Monkey Island** and click **Edit Game...**.
2. Open the **Paths** tab.
3. Next to **Extra Path**, click **Choose...** and select the
   `monkey1/cd_music_flac` folder.
4. Click **OK**.

The folder `monkey1/se_music_flac` holds the Special Edition music instead. Pick
that folder as the Extra Path if you prefer it.
