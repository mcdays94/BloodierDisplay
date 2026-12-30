# BloodierDisplay guide

How each part of the app behaves, including the limits. For installation, see the [README](../README.md#install).

- [First launch](#first-launch)
- [Adjust brightness](#adjust-brightness)
- [Adjust contrast and switch input](#adjust-contrast-and-switch-input)
- [Change resolution or refresh rate](#change-resolution-or-refresh-rate)
- [Save favourite resolutions](#save-favourite-resolutions)
- [Arrange displays](#arrange-displays)
- [Mirror or extend a display](#mirror-or-extend-a-display)
- [Add a virtual screen](#add-a-virtual-screen)
- [Prevent sleep](#prevent-sleep)
- [Choose keyboard shortcuts](#choose-keyboard-shortcuts)
- [Use the command line](#use-the-command-line)
- [Memory and processor use](#memory-and-processor-use)
- [Uninstall](#uninstall)

## First launch

The first launch shows a small window with your displays and two switches, one for the Mac's brightness keys and one for opening at login. Nothing changes until you choose Done. The window also says if macOS is hiding the menu bar icon or if BetterDisplay, Lunar or MonitorControl is open, since they can answer the same keys.

Open the app again at any time to get its menu in the middle of the screen, even if the icon is hidden. App Options has Open at Login, which is off until you choose it, and Reset All Settings. The app asks for no macOS permission, makes no network connection and sends no reports.

## Adjust brightness

Drag the slider below the current mode or choose a level under Display Options. BloodierDisplay tries Apple's backlight first, then a uniquely matched external DDC monitor reporting a usable range. DDC changes apply on release. Inactive and mirrored displays have no independent slider. Remove Dimming clears a software overlay without changing hardware brightness.

Hold Option as you open the menu to use software dimming instead. This is also the fallback when neither hardware method is available. The app puts a click-through black layer over that screen. The slider controls how much of the picture remains visible, from 10% to 100%. Return it to 100% or quit the app to remove the layer. While a screen is dimmed, the regular slider continues to control the layer until you remove it.

- `bloodier brightness DISPLAY` reads the current percentage. Add `--json` for the method, percentage, minimum and raw maximum.
- `bloodier brightness DISPLAY 65` sets the selected control to 65%. It does not silently add software dimming if a hardware write fails.
- `bloodier dim DISPLAY 40` sets only the software layer. The menu bar app must be running for software changes. A local macOS message port handles the layer, without a network listener or installed helper.
- Add `--dry-run` to a change to check the selected method and value without changing the display.

The hardware paths use private macOS APIs. See the [DisplayServices declarations](https://github.com/nriley/brightness/blob/master/brightness.c), [Apple silicon EDID access](https://notes.alinpanaitiu.com/Decoding-monitor-EDID-on-macOS/) and [DDC transport reference](https://github.com/MonitorControl/MonitorControl/blob/main/MonitorControl/Support/Arm64DDC.swift). A missing or ambiguous channel is not a hardware brightness reading of zero.

## Adjust contrast and switch input

Monitor Controls appears below Favourites for a display that answers over DDC. It holds a contrast slider, fixed contrast levels and the monitor's inputs. The app asks the monitor only when you open that submenu. The list comes from the monitor's own description of its ports. If a monitor does not describe them, the menu offers common inputs and says so.

Choosing another input takes this Mac's picture off the monitor. To come back, choose the old input in the same menu if macOS still lists the display. Otherwise use the monitor's own buttons.

- `bloodier contrast DISPLAY` reads the contrast. Add a percentage to change it.
- `bloodier input DISPLAY` lists the inputs and marks the one in use. `bloodier input DISPLAY usb-c` switches. Names such as `hdmi`, `hdmi2` and `dp` work, as do the numbers in the list.
- Add `--json` when reading or `--dry-run` when changing.

A monitor can stop answering this Mac once it shows another input, so the app does not treat silence as a failure. If the monitor still reports the old input after three requests, the app says so.

## Change resolution or refresh rate

Resolution groups modes with the same logical and backing size. Refresh Rate appears when the current size has more than one. "System rate" means macOS supplied no fixed rate.

To choose by exact size, try `bloodier set 1 1024x643@60:2x --dry-run`. The size is in logical points. The optional rate is in hertz with up to three decimal places. Add `:2x` for exactly twice as many pixels on each axis or `:1x` for unscaled output. If several modes match, choose a numeric ID. No command picks the nearest size.

On Apple Virtual panels in a macOS guest, the standard mode list can omit HiDPI timings. BloodierDisplay checks private CoreGraphics mode records for consistent IDs, size, flags, density and rate. It rechecks the timing before preview and reads the result back through the public API. This fallback does not run on physical Macs.

`bloodier set DISPLAY MODE` changes the screen immediately and prompts for confirmation in the graphical login session. The menu takes the same path. Do not use this command over SSH or in unattended scripts.

- Choose Revert or wait 15 seconds to request the previous mode. Escape and Return both revert when the confirmation has focus. If a command-line preview leaves another app in front, click Revert or wait for the countdown. Keep Until Logout accepts the change for this login session. The app never requests a permanent change.
- BloodierDisplay rejects inactive and mirrored screens, ambiguous IDs and modes Quartz marks unsuitable for the desktop. If Quartz substitutes a different mode, BloodierDisplay tries to restore the previous one only while the same monitor still has that exact substitute. It does not confirm the wrong mode.
- A preview uses Quartz's [app-only configuration scope](https://developer.apple.com/library/archive/documentation/GraphicsImaging/Conceptual/QuartzDisplayServicesConceptual/Articles/DisplayTransactions.html). If an app-only mode remains after an error, exit the process that initiated it to release the override.

## Save favourite resolutions

Choose Favourites, then Save Current Mode and a slot. Recall a saved resolution directly from Favourites, or use Clear Slot to remove it. The CLI uses `bloodier favourite DISPLAY SLOT save`, `use` or `clear`. Add `--dry-run` to check a command before applying it. Only `use` changes the screen and prompts for confirmation. Saving and clearing take effect immediately.

A slot belongs to a unique display UUID. It matches the logical size, backing pixel dimensions and refresh rate, so a changed numeric mode ID need not break a favourite. A missing or ambiguous timing cannot be applied.

## Arrange displays

With two or more extended screens, drag a numbered rectangle to snap it to another display. Press Escape to cancel. The bar marks the main screen. Option-click a rectangle to identify it or choose Identify Displays to show every screen number. In Display Options, use Move Display for exact alignment or Make Main Display to change the primary screen without changing relative spacing.

`bloodier layout` prints each display's ID, logical dimensions and top-left corner. The main display starts at (0, 0), positive x goes right and positive y goes down. Use `bloodier identify` or `bloodier identify DISPLAY` to show the same numbers on screen.

For example, with screens 1 and 2, `bloodier move 2 left 1 start --dry-run` previews display 2 to the left of display 1, aligned at the top. Use left, right, above or below. Start means top or left, end means bottom or right. Centre is the default.

Remove `--dry-run` to try the arrangement. Keep Until Logout accepts the change for this session. Revert or wait 15 seconds to request the previous layout. The app checks all screens before each [Quartz origin change](https://developer.apple.com/documentation/coregraphics/cgconfiguredisplayorigin(_:_:_:_:)). It refuses overlaps, disconnected islands, mirrored or inactive screens, and stale positions. It does not insert a screen by shifting neighbours out of the way.

## Mirror or extend a display

Mirroring is disabled in macOS guests. WindowServer aborted while cloning a virtual display in a macOS 26.6.2 guest, ending the login session. BloodierDisplay hides mirror actions and refuses mirror and unmirror commands when it detects a VM or cannot confirm a physical Mac. This guard does not change how other apps or System Settings handle mirrors.

On physical Macs, the app also refuses mirror changes involving its own virtual screen, in either direction. That combination has not been tested on physical hardware. Other eligible displays can still mirror each other.

On the source display, open Display Options, then Mirror Display and select the receiving screen. In the CLI, `bloodier mirror 1 2 --dry-run` previews showing display 1 on display 2. `bloodier unmirror 2 --dry-run` previews extending the desktop again. Remove the flag to try either change. The same 15-second confirmation applies. macOS can require a mirror connection, in which case Stop Mirroring is unavailable.

## Add a virtual screen

Virtual Screen creates a second desktop until you choose Disconnect or quit. Pick a preset or enter one or more modes in Custom. For example, `1280x800@60, 1024x640@60` offers two sizes. Use `1440x900@60 2x` for HiDPI. Enter the largest size first and use the same scale for each mode. The menu remembers the last custom input but does not reconnect on launch.

This experimental feature uses private macOS APIs. One virtual screen can be active at a time. The app disconnects it if connecting changes the main display, starts mirroring or fails to produce the requested mode. If macOS drops it, choose Remove Offline Virtual Screen before reconnecting.

The virtual desktop has no viewing window or stream. Move windows back before disconnecting. BloodierDisplay moves its dialogs to another available screen if they open on its virtual desktop. Making the virtual screen primary can still put other apps' windows out of view.

## Prevent sleep

Prevent Sleep can keep the Mac and displays awake while BloodierDisplay is open or while a specific display is connected. Rules start off and are saved locally. Clear All Sleep Rules also removes rules for disconnected screens. Quitting releases the app's requests without changing macOS power settings.

If macOS cannot report the connected screens, the previous sleep setting stays in effect. Retry Sleep Rules appears if the app could not read the displays or apply the saved rules.

## Choose keyboard shortcuts

All shortcuts start off. Under Keyboard Shortcuts, choose Control-Option-Command or Control-Shift-Command for an action or use All Shortcuts. The app reserves neither Control-Shift-Command-3 nor Control-Shift-Command-4, leaving those keys for macOS screenshots. The minus and equals key positions adjust brightness by five percentage points. Number keys 1 to 5 recall the corresponding favourite. These are physical US keyboard positions. Each action targets the screen under the pointer. A conflicting shortcut is unavailable and can be changed or switched off.

To use the Mac's own brightness keys, leave the switch on in the welcome window or turn on Use Mac Brightness Keys in the same menu. While an external display that macOS cannot adjust is connected, the keys move the display under the pointer in steps of five percentage points. That includes the built-in display, which then shows the app's bar. With no such display, and on the lock screen, macOS keeps the keys.

This needs no permission. The app asks each connected keyboard to send its brightness keys as F14 and F15, using the same setting as Apple's `hidutil`, and claims those two keys like any other shortcut. It never reads other keys. F14 and F15 on a larger keyboard work too. Only plain presses are claimed. Presses with a modifier key still go to macOS, so Shift-Option still changes the brightness in small steps.

The app keeps other key changes, such as a remapped Caps Lock, and removes only its own when you turn the choice off or quit. After a crash the keys still work on the built-in display, because macOS treats F14 and F15 as brightness keys. Opening the app again, reconnecting the keyboard or restarting the Mac clears what is left. The choice shows as unavailable if another app holds F14 or F15, or if a keyboard refuses the change. macOS refuses it when another app also remaps letters or numbers on that keyboard.

A brightness change from a key, a shortcut or a menu level shows a small bar near the bottom of that screen with its name and level, then fades. A sun marks hardware brightness and a circle filled on the left marks software dimming. Contrast changes from the menu use the same bar and say so. The bar ignores clicks, never takes focus and skips its animations when Reduce Motion is on.

The app saves slots and shortcut choices in the local macOS preference domain `io.github.mcdays94.bloodierdisplay`. It registers only enabled shortcuts, while the menu app runs. No key logger or polling service is needed.

## Use the command line

The app and the command are the same file. To run it as `bloodier`, link it into a folder on your `PATH`:

```sh
sudo mkdir -p /usr/local/bin
sudo ln -s /Applications/BloodierDisplay.app/Contents/MacOS/bloodier /usr/local/bin/bloodier
```

These commands change nothing:

```sh
bloodier list
bloodier list --json
bloodier layout --json
bloodier modes DISPLAY --json
bloodier brightness DISPLAY --json
bloodier contrast DISPLAY --json
bloodier input DISPLAY --json
bloodier favourite DISPLAY --json
bloodier menu --json
```

Replace `DISPLAY` with an ID from `list`. Use a mode ID from that display's `modes` output. Read both lists again after reconnecting a monitor, because the numbers can change. Refresh rates in JSON are in millihertz.

Commands that change something accept `--dry-run`, which checks the request and shows the result without applying it. `bloodier help` lists everything.

Exit codes are 0 for success, 1 for unavailable or failed, 2 for an invalid command and 3 for a reverted change.

## Memory and processor use

The app builds its menu when you open it and releases the items when it closes. It reads a list of modes only for a display whose modes you need. A one-shot timer runs during a change confirmation or while the brightness bar shows. Nothing polls in the background.

From a copy of the source, `make measure` reports file sizes and the cost of reading the layout and building the menu once.

## Uninstall

1. Turn off Open at Login in App Options if you turned it on.
2. Choose Quit BloodierDisplay. This gives the brightness keys back to macOS.
3. Move the app to the Trash.
4. To remove saved settings, run `defaults delete io.github.mcdays94.bloodierdisplay` in Terminal.
