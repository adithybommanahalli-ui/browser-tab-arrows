# Browser Tab Arrows

On Windows, hold **Ctrl** and tap **→** for the next browser tab or **←** for the previous one.

![Animated demonstration of Ctrl + Right moving from Weather to Music to Notes and Ctrl + Left moving back](demo/tab-switching.gif)

[Download the 8-second demo video (MP4)](https://raw.githubusercontent.com/adithybommanahalli-ui/browser-tab-arrows/main/demo/tab-switching.mp4)

The script uses AutoHotkey v2 to send the browser’s built-in tab shortcuts.

| Press | Action | Shortcut sent |
| --- | --- | --- |
| Ctrl + ← | Previous tab | Ctrl + Page Up |
| Ctrl + → | Next tab | Ctrl + Page Down |

The shortcuts work while Chrome, Edge, Firefox, or Brave is active. Other apps keep their usual keyboard behavior.

**Typing in a browser?** These shortcuts replace word-by-word cursor movement even in the address bar and text fields. To keep word navigation, change `^Left` and `^Right` to `^!Left` and `^!Right` in the script, then reload it. This adds Alt to both shortcuts.

## Run on Windows

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Download [BrowserTabs.ahk](BrowserTabs.ahk) using the **Download raw file** button and save it somewhere permanent.
3. Double-click the script. Open two browser tabs and press Ctrl + → followed by Ctrl + ← to switch back.

To start automatically, press Win + R, enter `shell:startup`, and place a shortcut to the script in that folder.

## Pause or remove

Right-click the script’s AutoHotkey tray icon and select **Suspend Hotkeys** to temporarily restore normal arrow behavior, or **Exit** to stop the script. Remove its shortcut from the Startup folder to prevent it from launching at sign-in.
