# Browser Tab Arrows & Mouse App Switch

Two independent AutoHotkey v2 shortcuts for Windows. Run either script or both together.

| Script | What it does |
| --- | --- |
| [BrowserTabs.ahk](BrowserTabs.ahk) | Switch browser tabs with **Ctrl + ←** and **Ctrl + →**. |
| [MouseAppSwitch.ahk](MouseAppSwitch.ahk) | Switch Windows apps by holding the **right mouse button** and scrolling. |

## Switch apps with the mouse

1. Hold the **right mouse button** and keep the mouse still.
2. **Scroll down** for the next window (Alt + Tab) or **scroll up** for the previous one (Alt + Shift + Tab). The first tick opens the switcher. Keep scrolling to move the highlight.
3. **Release the right button** to activate the highlighted window.

For a quick switch to your last app, hold the right button, scroll down one tick, and release.

Both thumb buttons keep their usual Back and Forward actions. Middle-click and ordinary scrolling also stay unchanged.

**Right-clicks and dragging.** A plain right-click is sent on release. Moving the pointer 7 pixels along either axis before the first wheel tick starts a right-drag instead. You can adjust `dragPixels` in the script and reload it. Apps that act as soon as you press the right button may feel different.

## Switch browser tabs

![Animated demonstration of Ctrl + Right moving from Weather to Music to Notes and Ctrl + Left moving back](demo/tab-switching.gif)

[Download the 8-second demo video (MP4)](https://raw.githubusercontent.com/adithybommanahalli-ui/browser-tab-arrows/main/demo/tab-switching.mp4)

| Press | Action | Shortcut sent |
| --- | --- | --- |
| Ctrl + ← | Previous tab | Ctrl + Page Up |
| Ctrl + → | Next tab | Ctrl + Page Down |

The shortcuts work while Chrome, Edge, Firefox, or Brave is active. Other apps keep their usual keyboard behavior.

**Typing in a browser?** These shortcuts replace word-by-word cursor movement even in the address bar and text fields. To keep word navigation, change `^Left` and `^Right` to `^!Left` and `^!Right` in the script, then reload it. This adds Alt to both shortcuts.

## Run on Windows

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Open [BrowserTabs.ahk](BrowserTabs.ahk), [MouseAppSwitch.ahk](MouseAppSwitch.ahk), or both. On each file page, choose **Download raw file** and save the script somewhere permanent.
3. Double-click each script you want to run. Each has its own AutoHotkey icon in the system tray.

To start at sign-in, press **Win + R**, enter `shell:startup`, and place a shortcut to each desired script in that folder.

## Pause or remove

Hover over the AutoHotkey tray icons to identify the script. Right-click its icon and select **Suspend Hotkeys** to pause its shortcuts or **Exit** to stop it. Remove its shortcut from the Startup folder to prevent it from launching at sign-in.
