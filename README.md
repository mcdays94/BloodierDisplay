# BloodierDisplay

Control Mac displays from the menu bar or the command line. BloodierDisplay is an independent project written in [Blood](https://blood-lang.org/), including the AppKit and Quartz bindings, tests and icon packer. It uses system frameworks directly. There is no separate runtime to install.

**Experimental.** This is a local development build for Apple silicon. The [parity tracker](docs/parity.md) and [Pro checks](docs/pro-parity.md) separate implemented workflows, hardware checks and missing features.

## Build and test

Use macOS 15 or later, Blood 0.0.23 on your PATH, Make and Apple's command line developer tools. Xcode's pngcrush is optional. The build uses it when available to compress the [Spill icon](mac/Spill.svg) without reducing resolution. Toolchain auto-download is disabled.

```sh
make verify
# Or specify the compiler explicitly:
make BLOOD=/absolute/path/to/bin/blood verify
```

This checks all three Blood packages, tests the display logic, builds an ad hoc signed app and compares its actual CLI output with an offscreen AppKit menu. Verification reads the current displays, including brightness where supported. It never registers global shortcuts, writes preferences or intentionally changes a display. Use `make test` for the simulated and offscreen tests without querying attached hardware.

`make build` produces `target/BloodierDisplay.app`. The shortcut `target/bloodier` is a hard link to its executable. Keep the bundle together when moving it.

## Run locally

Open `target/BloodierDisplay.app` to use the menu bar. The first launch shows a small window with your displays and two switches, one for the Mac's brightness keys and one for opening at login. Nothing changes until you choose Done. The window also says if macOS is hiding the menu bar icon or if BetterDisplay, Lunar or MonitorControl is open, since they can answer the same keys.

Open the app again at any time to get its menu in the middle of the screen, even if the icon is hidden. App Options has Open at Login, which is off until you choose it, and Reset All Settings. The app asks for no macOS permission, makes no network connection and sends no reports. A copy from the internet needs approval in Privacy & Security the first time, because this build is not signed with an Apple developer account.

The [Spill icon](mac/Spill.svg) uses Blood's red and black palette. The menu bar keeps a monochrome display symbol. Click it to refresh the list. Resolution groups modes with the same logical and backing dimensions. Refresh Rate appears when more than one timing is available for the current size. "System rate" means Quartz supplied no fixed rate.

The CLI and app use the same executable. These commands do not change any settings:

```sh
target/bloodier list
target/bloodier list --json
target/bloodier layout --json
target/bloodier main DISPLAY --dry-run
target/bloodier mirror SOURCE TARGET --dry-run
target/bloodier unmirror TARGET --dry-run
target/bloodier favourite DISPLAY --json
target/bloodier favourite DISPLAY 1 save --dry-run
target/bloodier move DISPLAY left ANCHOR centre --dry-run
target/bloodier brightness DISPLAY --json
target/bloodier brightness DISPLAY 65 --dry-run
target/bloodier dim DISPLAY 40 --dry-run
target/bloodier modes DISPLAY --json
target/bloodier set DISPLAY MODE --dry-run
target/bloodier menu --json
target/bloodier menu --count
```

Replace `DISPLAY` with a decimal ID from `list`. Use a mode ID from that display's `modes` output. Read both lists again after reconnecting a monitor. Mode IDs are display-specific. JSON rates are in millihertz. The two menu commands return the Blood rows and the number of items AppKit constructed offscreen.

## Arrange displays

With two or more extended screens, drag a numbered rectangle to snap it to another display. Press Escape to cancel. The bar marks the main screen. Option-click a rectangle to identify it or choose Identify Displays to show every screen number. In Display Options, use Move Display for exact alignment or Make Main Display to change the primary screen without changing relative spacing.

`target/bloodier layout` prints each display's ID, logical dimensions and top-left corner. The main display starts at (0, 0), positive x goes right and positive y goes down. Use `target/bloodier identify` or `target/bloodier identify DISPLAY` to show the same numbers on screen.

For example, with screens 1 and 2, `target/bloodier move 2 left 1 start --dry-run` previews display 2 to the left of display 1, aligned at the top. Use left, right, above or below. Start means top or left, end means bottom or right. Centre is the default.

Remove `--dry-run` to try the arrangement. Keep Until Logout accepts the change for this session. Revert or wait 15 seconds to request the previous layout. The app checks all screens before each [Quartz origin change](https://developer.apple.com/documentation/coregraphics/cgconfiguredisplayorigin(_:_:_:_:)). It refuses overlaps, disconnected islands, mirrored or inactive screens, and stale positions. It does not insert a screen by shifting neighbours out of the way.

## Mirror or extend a display

Mirroring is disabled in macOS guests. WindowServer aborted while cloning a virtual display in a macOS 26.6.2 guest, ending the login session. BloodierDisplay hides mirror actions and refuses mirror and unmirror commands when it detects a VM or cannot confirm a physical Mac. This guard does not change how other apps or System Settings handle mirrors.

On physical Macs, the app also refuses mirror changes involving its own virtual screen, in either direction. That combination has not been tested on physical hardware. Other eligible displays can still mirror each other.

On the source display, open Display Options, then Mirror Display and select the receiving screen. In the CLI, `target/bloodier mirror 1 2 --dry-run` previews showing display 1 on display 2. `target/bloodier unmirror 2 --dry-run` previews extending the desktop again. Remove the flag to try either change. The same 15-second confirmation applies. macOS can require a mirror connection, in which case Stop Mirroring is unavailable.

## Extend the desktop temporarily

Virtual Screen creates a second desktop until you choose Disconnect or quit. Pick a preset or enter one or more modes in Custom. For example, `1280x800@60, 1024x640@60` offers two sizes. Use `1440x900@60 2x` for HiDPI. Enter the largest size first and use the same scale for each mode. The menu remembers the last custom input but does not reconnect on launch.

This experimental feature uses private macOS APIs. One virtual screen can be active at a time. The app disconnects it if connecting changes the main display, starts mirroring or fails to produce the requested mode. If macOS drops it, choose Remove Offline Virtual Screen before reconnecting.

The virtual desktop has no viewing window or stream. Move windows back before disconnecting. BloodierDisplay moves its dialogs to another available screen if they open on its virtual desktop. Making the virtual screen primary can still put other apps' windows out of view.

## Prevent idle sleep

Prevent Sleep can keep the Mac and displays awake while BloodierDisplay is open or while a specific display is connected. Rules start off and are saved locally. Clear All Sleep Rules also removes rules for disconnected screens. Quitting releases the app's requests without changing macOS power settings.

If macOS cannot report the connected screens, the previous sleep setting stays in effect. Retry Sleep Rules appears if the app could not read the displays or apply the saved rules.

## Save favourite resolutions

Choose Favourites, then Save Current Mode and a slot. Recall a saved resolution directly from Favourites, or use Clear Slot to remove it. The CLI uses `target/bloodier favourite DISPLAY SLOT save`, `use` or `clear`. Add `--dry-run` to check a command before applying it. Only `use` changes the screen and prompts for confirmation. Saving and clearing take effect immediately.

A slot belongs to a unique display UUID. It matches the logical size, backing pixel dimensions and refresh rate, so a changed numeric mode ID need not break a favourite. A missing or ambiguous timing cannot be applied.

## Choose keyboard shortcuts

All shortcuts start off. Under Keyboard Shortcuts, choose Control-Option-Command or Control-Shift-Command for an action or use All Shortcuts. The app reserves neither Control-Shift-Command-3 nor Control-Shift-Command-4, leaving those keys for macOS screenshots. The minus and equals key positions adjust brightness by five percentage points. Number keys 1 to 5 recall the corresponding favourite. These are physical US keyboard positions. Each action targets the screen under the pointer. A conflicting shortcut is unavailable and can be changed or switched off.

To use the Mac's own brightness keys, leave the switch on in the welcome window or turn on Use Mac Brightness Keys in the same menu. While an external display that macOS cannot adjust is connected, the keys move the display under the pointer in steps of five percentage points. That includes the built-in display, which then shows the app's bar. With no such display, and on the lock screen, macOS keeps the keys.

This needs no permission. The app asks each connected keyboard to send its brightness keys as F14 and F15, using the same setting as Apple's `hidutil`, and claims those two keys like any other shortcut. It never reads other keys. F14 and F15 on a larger keyboard work too. Only plain presses are claimed. Presses with a modifier key still go to macOS, so Shift-Option still changes the brightness in small steps.

The app keeps other key changes, such as a remapped Caps Lock, and removes only its own when you turn the choice off or quit. After a crash the keys still work on the built-in display, because macOS treats F14 and F15 as brightness keys. Opening the app again, reconnecting the keyboard or restarting the Mac clears what is left. The choice shows as unavailable if another app holds F14 or F15, or if a keyboard refuses the change. macOS refuses it when another app also remaps letters or numbers on that keyboard.

A brightness change from a key, a shortcut or a menu level shows a small bar near the bottom of that screen with its name and level, then fades. A sun marks hardware brightness and a circle filled on the left marks software dimming. Contrast changes from the menu use the same bar and say so. The bar ignores clicks, never takes focus and skips its animations when Reduce Motion is on.

The app saves slots and shortcut choices in the local macOS preference domain `local.bloodierdisplay.app`. It registers only enabled shortcuts, while the menu app runs. No key logger or polling service is needed.

## Adjust brightness

Drag the slider below the current mode or choose a level under Display Options. BloodierDisplay tries Apple's backlight first, then a uniquely matched external DDC monitor reporting a usable range. DDC changes apply on release. Inactive and mirrored displays have no independent slider. Remove Dimming clears a software overlay without changing hardware brightness.

Hold Option as you open the menu to use software dimming instead. This is also the fallback when neither hardware method is available. The app puts a click-through black layer over that screen. The slider controls how much of the picture remains visible, from 10% to 100%. Return it to 100% or quit the app to remove the layer. While a screen is dimmed, the regular slider continues to control the layer until you remove it.

- `target/bloodier brightness DISPLAY` reads the current percentage. Add `--json` for the method, percentage, minimum and raw maximum.
- `target/bloodier brightness DISPLAY 65` sets the selected control to 65%. It does not silently add software dimming if a hardware write fails.
- `target/bloodier dim DISPLAY 40` sets only the software layer. The menu bar app must be running for software changes. A local macOS message port handles the layer, without a network listener or installed helper.
- Add `--dry-run` to a change to check the selected method and value without changing the display.

The hardware paths use private macOS APIs. See the [DisplayServices declarations](https://github.com/nriley/brightness/blob/master/brightness.c), [Apple silicon EDID access](https://notes.alinpanaitiu.com/Decoding-monitor-EDID-on-macOS/) and [DDC transport reference](https://github.com/MonitorControl/MonitorControl/blob/main/MonitorControl/Support/Arm64DDC.swift). A missing or ambiguous channel is not a hardware brightness reading of zero.

## Adjust contrast and switch input

Monitor Controls appears below Favourites for a display that answers over DDC. It holds a contrast slider, fixed contrast levels and the monitor's inputs. The app asks the monitor only when you open that submenu. The list comes from the monitor's own description of its ports. If a monitor does not describe them, the menu offers common inputs and says so.

Choosing another input takes this Mac's picture off the monitor. To come back, choose the old input in the same menu if macOS still lists the display. Otherwise use the monitor's own buttons.

- `target/bloodier contrast DISPLAY` reads the contrast. Add a percentage to change it.
- `target/bloodier input DISPLAY` lists the inputs and marks the one in use. `target/bloodier input DISPLAY usb-c` switches. Names such as `hdmi`, `hdmi2` and `dp` work, as do the numbers in the list.
- Add `--json` when reading or `--dry-run` when changing.

A monitor can stop answering this Mac once it shows another input, so the app does not treat silence as a failure. If the monitor still reports the old input after three requests, the app says so.

## Try a mode

To choose by exact size, try `target/bloodier set 1 1024x643@60:2x --dry-run`. The size is in logical points. The optional rate is in hertz with up to three decimal places. Add `:2x` for exactly twice as many pixels on each axis or `:1x` for unscaled output. If several modes match, choose a numeric ID. No command picks the nearest size.

On Apple Virtual panels in a macOS guest, the standard mode list can omit HiDPI timings. BloodierDisplay checks private CoreGraphics mode records for consistent IDs, size, flags, density and rate. It rechecks the timing before preview and reads the result back through the public API. This fallback does not run on physical Macs.

`target/bloodier set DISPLAY MODE` changes the screen immediately and prompts for confirmation in the graphical login session. The menu takes the same path. Do not use this command over SSH or in unattended scripts.

- Choose Revert or wait 15 seconds to request the previous mode. Escape and Return both revert when the confirmation has focus. If a command-line preview leaves another app in front, click Revert or wait for the countdown. Keep Until Logout accepts the change for this login session. The app never requests a permanent change.
- BloodierDisplay rejects inactive and mirrored screens, ambiguous IDs and modes Quartz marks unsuitable for the desktop. If Quartz substitutes a different mode, BloodierDisplay tries to restore the previous one only while the same monitor still has that exact substitute. It does not confirm the wrong mode.
- A preview uses Quartz's [app-only configuration scope](https://developer.apple.com/library/archive/documentation/GraphicsImaging/Conceptual/QuartzDisplayServicesConceptual/Articles/DisplayTransactions.html). If an app-only mode remains after an error, exit the process that initiated it to release the override.
- Exit codes: 0 success, 1 unavailable or failed, 2 invalid command, 3 reverted.

## Resource use

`make measure` reports the binary and icon sizes and runs macOS `time -l` on a layout read and an offscreen menu build. These are short-lived process measurements. They do not measure an idle menu bar session.

The app builds the menu on demand and releases its items after tracking. It reads a mode catalogue only for a screen whose modes are needed. Screen notifications update dimming panels. A one-shot timer runs during a change confirmation or while the brightness bar shows. The bar reuses one panel and releases it after fading.

## Contributing

See [Contributing](CONTRIBUTING.md) for the source map, test rules and release checks. [MIT licence](LICENSE), copyright 2026 BloodierDisplay contributors.
