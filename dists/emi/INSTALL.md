# Escape from Monkey Island with ScummVM

This ScummVM build includes the fix for the crash on text ending in a space
(PR #7905). You need your own copy of the game, for example from Steam or GOG.

## 1. Install ScummVM

**Windows:** Extract the zip. Right-click `scummvm.exe` and choose
**Send to > Desktop (create shortcut)**. Start ScummVM from that shortcut.

**macOS:** Unzip, then drag `ScummVM.app` into **Applications**. The first time,
right-click it and choose **Open**. If macOS still blocks it, run
`xattr -dr com.apple.quarantine /Applications/ScummVM.app` in Terminal.

## 2. Find the game folder

It is the folder that contains `Monkey4.exe` and `artAll.m4b`.

- Steam on Windows: `C:\Program Files (x86)\Steam\steamapps\common\Escape from Monkey Island`
- On a Mac, copy that folder from a Windows install to any place on your Mac.

## 3. Add the game

1. Start ScummVM and click **Add Game...**.
2. Choose the game folder from step 2 and click **Choose**.
3. Click **OK** in the game options window.

## 4. Play

Select **Escape from Monkey Island** in the list and click **Start**.

If it crashes at startup, select the game, click **Edit Game...**, open the
**Graphics** tab and set the renderer to **Software renderer**.
