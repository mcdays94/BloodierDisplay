# BloodierDisplay guide

How each part of the app behaves, including the limits. For installation, see the [README](../README.md#install).

Your displays:

- [First launch](#first-launch)
- [Make everything larger or smaller](#make-everything-larger-or-smaller)
- [Add more sizes](#add-more-sizes)
- [Change resolution or refresh rate](#change-resolution-or-refresh-rate)
- [Save favourite resolutions](#save-favourite-resolutions)
- [Arrange displays](#arrange-displays)
- [Rotate, rename or disconnect a display](#rotate-rename-or-disconnect-a-display)
- [Mirror or extend a display](#mirror-or-extend-a-display)

Light and colour:

- [Adjust brightness](#adjust-brightness)
- [Change the picture](#change-the-picture)
- [Use the monitor's own controls](#use-the-monitors-own-controls)
- [Choose the colour mode, profile or preset](#choose-the-colour-mode-profile-or-preset)
- [Switch Dark Mode, Night Shift, True Tone or automatic brightness](#switch-dark-mode-night-shift-true-tone-or-automatic-brightness)

Tools:

- [Show a window or display in a floating window](#show-a-window-or-display-in-a-floating-window)
- [Add virtual screens](#add-virtual-screens)
- [Prevent sleep](#prevent-sleep)
- [Let displays follow a rule](#let-displays-follow-a-rule)
- [Choose keyboard shortcuts](#choose-keyboard-shortcuts)
- [Use the command line](#use-the-command-line)
- [Use it from an AI tool](#use-it-from-an-ai-tool)

The app itself:

- [Choose what the menu shows](#choose-what-the-menu-shows)
- [Save your settings to a file](#save-your-settings-to-a-file)
- [Memory and processor use](#memory-and-processor-use)
- [Uninstall](#uninstall)

## First launch

The first launch shows a small window with your displays and two switches, one for the Mac's brightness keys and one for opening at login. Nothing changes until you choose Done. The window also says if macOS is hiding the menu bar icon or if BetterDisplay, Lunar or MonitorControl is open, since they can answer the same keys.

Open the app again at any time to get its menu at the top of the screen, even if the icon is hidden. App Options has Open at Login, which is off until you choose it. The app asks for no macOS permission, makes no network connection and sends no reports. Only [adding sizes](#add-more-sizes) needs a password.

## Make everything larger or smaller

Drag Size, below the display's name. Left gives larger text, right gives more space. The number on the right follows as you drag, and the display changes when you let go. The menu stays open so you can try another stop, unless the slider would end up off a smaller screen.

Each stop is a size that macOS draws at twice the width and height and then fits to the panel. The slider offers only sizes in the panel's own shape at the refresh rate in use, from a third of its pixels in each direction up to all of them. It never goes below 900 points wide. A display with fewer than two such sizes has no slider. Every other size is still under Resolution.

There is no 15-second countdown here, because the monitor keeps receiving the same signal and only the picture inside it changes. On a Dell at 100 Hz, the signal was the same before and after a change. The app first tries the size for itself alone, reads it back and only then applies it until you log out. If macOS answers with another size, the app goes back.

The app remembers the size you choose for each display. It puts that size back when the app opens or the display reconnects, as long as the app is running. If you later choose another size elsewhere, such as in System Settings, the app follows that choice the next time you open its menu.

macOS leaves some of these sizes out of the list it gives to apps. For external monitors and Apple Virtual screens, the app finds them in private CoreGraphics records. It uses one only if its number, size, density, flags and rate agree, and checks it again before the change.

- `bloodier size DISPLAY` lists the stops and marks the current one. Add `--json` for scripts.
- `bloodier size DISPLAY larger` or `smaller` moves one stop, or about a twelfth of the way when there are many. `bloodier size DISPLAY 1344x756` picks one. Add `--dry-run` to check first.
- Two optional [keyboard shortcuts](#choose-keyboard-shortcuts) do the same.

On a MacBook with a notch, choose Display Options, Screen Setup, then Hide the Notch. The desktop then starts below it, at the same width. The Size slider keeps the notch hidden until you turn this off. The command is `bloodier size DISPLAY hide-notch`, or `show-notch` to bring it back.

## Add more sizes

macOS offers only a few sharp sizes on most monitors. Choose Add More Sizes below the slider to fill the gaps. A 1080p Dell goes from 6 sizes to 62, in steps of 16 points. Larger panels get steps of 32 points or more, so that no monitor has more than about 65 stops. The added sizes are on the slider only. The Resolution list shows one while you use it.

macOS reads these sizes from a system file for that monitor model, so it asks for an administrator password. The app never sees the password. On macOS 27, the password window also says that Apple could not verify the app, because it isn't signed with a paid developer account. The file goes in `/Library/Displays/Contents/Resources/Overrides`, holds only the sizes and applies to every monitor of that model and every user of the Mac. If macOS ships its own file for the monitor, the app keeps those settings. If another app has already put a file there, BloodierDisplay leaves it alone and doesn't offer more sizes.

The monitor then goes black for a moment, because the app disconnects and reconnects it in software. Your size, position and brightness come back. If it's the only screen in use, the app asks you to unplug it and plug it back in instead.

Added sizes stay after you quit the app or restart the Mac. To undo them, open Display Options and choose Remove Added Sizes. This removes the file and any folder left empty. If you were using an added size, you get the nearest one macOS has.

- `bloodier size DISPLAY add` and `bloodier size DISPLAY remove` do the same. Add `--dry-run` to see the file first.
- This works for external monitors. It isn't available for the built-in display, which reads such a file only when the Mac starts, or for virtual screens.

## Adjust brightness

Drag the Brightness slider or choose a level under Display Options. On a monitor, a dot on the slider marks the lowest level of its own backlight. Left of the dot, down to −25%, the Mac darkens the picture instead.

On a screen with range to spare, such as a MacBook Pro's, the dot marks 100%. Right of it, up to 125%, the picture gets up to twice as bright. That drains a battery faster. It ends when you or macOS turn the screen below 100%.

BloodierDisplay tries Apple's backlight first, then a uniquely matched external DDC monitor reporting a usable range. DDC changes apply on release, and the percentage follows as you drag. Inactive and mirrored displays have no independent slider. Remove Dimming clears a software overlay without changing hardware brightness.

Hold Option as you open the menu to use software dimming instead. This is also the fallback when neither hardware method is available. The app puts a click-through black layer over that screen. The slider controls how much of the picture remains visible, from 10% to 100%. Return it to 100% or quit the app to remove the layer. While a screen is dimmed, the regular slider continues to control the layer until you remove it.

- `bloodier brightness DISPLAY` reads the current percentage. Add `--json` for the method, percentage, minimum and raw maximum.
- `bloodier brightness DISPLAY 65` sets the selected control to 65%. It does not silently add software dimming if a hardware write fails.
- `bloodier brightness DISPLAY up` or `down` moves one step, like the brightness keys. The step is under Tools, Keyboard Shortcuts, Brightness Step.
- `bloodier dim DISPLAY 40` sets only the software layer. The menu bar app must be running for software changes. A local macOS message port handles the layer, without a network listener or installed helper.
- Add `--dry-run` to a change to check the selected method and value without changing the display.

The hardware paths use private macOS APIs. See the [DisplayServices declarations](https://github.com/nriley/brightness/blob/master/brightness.c), [Apple silicon EDID access](https://notes.alinpanaitiu.com/Decoding-monitor-EDID-on-macOS/) and [DDC transport reference](https://github.com/MonitorControl/MonitorControl/blob/main/MonitorControl/Support/Arm64DDC.swift). A missing or ambiguous channel is not a hardware brightness reading of zero.

## Change the picture

Picture appears below Favourites for every display. These sliders change the colours this Mac sends, so they work on any screen, including one with no controls of its own.

- Extra dimming goes darker than the display's lowest brightness, down to 5%.
- Contrast and Gamma start in the middle. Red, Green and Blue start at 100%.
- Warmth goes from cool to warm.
- Invert Colours swaps light and dark, like a negative. Fewer Colours keeps only 2 to 32 steps of each colour.
- Black Out This Display shows black until you choose it again. It is refused when no other display would stay visible.
- Reset Picture puts everything back.

The app remembers these for each display, except blackout. macOS drops them when the app quits or crashes, so you always get the normal picture back. They don't show up in screenshots.

- `bloodier warmth DISPLAY 80` sets one. The others are `shade`, `tone` for contrast, `gamma`, `red`, `green`, `blue` and `boost`. Leave out the number to read the value. Changing one needs the menu bar app running. `boost`, from 0 to 100, is the part of the brightness slider past 100%.
- `bloodier blackout DISPLAY on` and `bloodier invert DISPLAY on` do the same as the menu, with `off` to go back. `bloodier colours DISPLAY 16` keeps 16 steps, and `all` brings them back.

## Use the monitor's own controls

Monitor Controls appears for a display that answers over DDC. The app asks the monitor what it has when you open that submenu, and shows only that. It can offer contrast, sharpness, volume, red, green and blue levels, colour presets, inputs and turning the monitor off. If a monitor does not list its inputs, the menu offers common ones and says so.

Rename Input gives an input a name you know better, such as Console for HDMI 2. Only this app uses it.

Choosing another input takes this Mac's picture off the monitor. To come back, choose the old input in the same menu if macOS still lists the display. Otherwise use the monitor's own buttons. The same goes for Turn Off Monitor. macOS keeps its windows on it, and you turn it on with its power button.

- `bloodier contrast DISPLAY` reads the contrast. Add a percentage to change it. `volume`, `sharpness`, `red-gain`, `green-gain` and `blue-gain` work the same way.
- `bloodier input DISPLAY` lists the inputs and marks the one in use. `bloodier input DISPLAY usb-c` switches. Names such as `hdmi`, `hdmi2` and `dp` work, as do your own names and the numbers in the list.
- `bloodier name DISPLAY hdmi2 "Console"` renames an input. An empty name, `""`, goes back to the old one.
- `bloodier vcp DISPLAY CODE` reads any control by its DDC code, in hexadecimal, and a value after it sends one. Check the code first. A wrong one can change a setting you then have to undo on the monitor.
- `bloodier edid DISPLAY` prints the monitor's description of itself. It includes the serial number, so take care where you paste it.

A monitor can stop answering this Mac once it shows another input, so the app does not treat silence as a failure. If the monitor still reports the old input after three requests, the app says so.

## Choose the colour mode, profile or preset

All three are under Display Options, then Screen Setup. Each appears only if the display has a choice.

Colour Mode is the form of the picture on the cable. macOS picks one for each monitor and has no setting for it. If text on a monitor has coloured edges or black looks grey, try RGB at full range. The app offers only the modes the monitor lists for the size and rate you are using. The screen can go black for a moment. After 15 seconds the old mode comes back unless you choose Keep. The app then puts your choice back when it opens and when the monitor reconnects.

Colour Profile offers the display's own profile and those installed on the Mac, like System Settings. Reference Preset offers Apple's presets on displays that have them. High Dynamic Range is a switch for displays that support it. I have not been able to test that switch.

- `bloodier signal DISPLAY` lists the colour modes. Add a number to choose one, or 0 to let macOS choose again.
- `bloodier profile DISPLAY` and `bloodier preset DISPLAY` also list their choices with a number for each.
- `bloodier hdr DISPLAY on` or `off` switches High Dynamic Range.

## Switch Dark Mode, Night Shift, True Tone or automatic brightness

These are under Tools, Appearance. The menu shows only those your Mac has. The command is `bloodier appearance night-shift on`, with `dark-mode`, `true-tone` or `auto-brightness` for the others.

Automatic Brightness is macOS's own setting for the built-in display. To have monitors follow it, turn on [Move Brightness Together](#let-displays-follow-a-rule) as well. A [rule](#let-displays-follow-a-rule) can also turn Dark Mode on when the room is dark.

## Change resolution or refresh rate

Resolution groups modes with the same logical and backing size. Refresh Rate appears when the current size has more than one. "System rate" means macOS supplied no fixed rate.

To choose by exact size, try `bloodier set 1 1024x643@60:2x --dry-run`. The size is in logical points. The optional rate is in hertz with up to three decimal places. Add `:2x` for exactly twice as many pixels on each axis or `:1x` for unscaled output. If several modes match, choose a numeric ID. No command picks the nearest size.

For external monitors and Apple Virtual screens, the list includes the HiDPI sizes macOS leaves out for apps, found as described under [Make everything larger or smaller](#make-everything-larger-or-smaller). The app checks the timing again before a preview and reads the result back through the public API.

`bloodier set DISPLAY MODE` changes the screen immediately and prompts for confirmation in the graphical login session. The menu takes the same path. Do not use this command over SSH or in unattended scripts.

- Choose Revert or wait 15 seconds to request the previous mode. Escape and Return both revert when the confirmation has focus. If a command-line preview leaves another app in front, click Revert or wait for the countdown. Keep Until Logout accepts the change for this login session. The app never requests a permanent change.
- BloodierDisplay rejects inactive and mirrored screens, ambiguous IDs and modes Quartz marks unsuitable for the desktop. If Quartz substitutes a different mode, BloodierDisplay tries to restore the previous one only while the same monitor still has that exact substitute. It does not confirm the wrong mode.
- A preview uses Quartz's [app-only configuration scope](https://developer.apple.com/library/archive/documentation/GraphicsImaging/Conceptual/QuartzDisplayServicesConceptual/Articles/DisplayTransactions.html). If an app-only mode remains after an error, exit the process that initiated it to release the override.

## Save favourite resolutions

Choose Favourites, then Save Current Mode and a slot. Recall a saved resolution directly from Favourites, or use Clear Slot to remove it. The CLI uses `bloodier favourite DISPLAY SLOT save`, `use` or `clear`. Add `--dry-run` to check a command before applying it. Only `use` changes the screen and prompts for confirmation. Saving and clearing take effect immediately.

A slot belongs to a unique display UUID. It matches the logical size, backing pixel dimensions and refresh rate, so a changed numeric mode ID need not break a favourite. A missing or ambiguous timing cannot be applied.

## Arrange displays

With two or more extended screens, drag a numbered rectangle to any place along the edge of another one. It snaps when the edges or centres are close to lining up. Press Escape to cancel. The bar marks the main screen. Option-click a rectangle to identify it, or choose Tools, then Identify Displays, to show every screen number. In Display Options, use Move Display for exact alignment or Make Main Display to change the primary screen without changing relative spacing.

`bloodier layout` prints each display's ID, logical dimensions and top-left corner. The main display starts at (0, 0), positive x goes right and positive y goes down. Use `bloodier identify` or `bloodier identify DISPLAY` to show the same numbers on screen.

For example, with screens 1 and 2, `bloodier move 2 left 1 start --dry-run` previews display 2 to the left of display 1, aligned at the top. Use left, right, above or below. Start means top or left, end means bottom or right. Centre is the default. A number places it freely, so `bloodier move 2 right 1 120` starts 120 points below the top of display 1. The two edges must touch. When you drag a rectangle, at least 60 points of them do.

To have the app keep an arrangement for each set of displays, turn on [Put Displays Back in Place](#let-displays-follow-a-rule).

Remove `--dry-run` to try the arrangement. Keep Until Logout accepts the change for this session. Revert or wait 15 seconds to request the previous layout. The app checks all screens before each [Quartz origin change](https://developer.apple.com/documentation/coregraphics/cgconfiguredisplayorigin(_:_:_:_:)). It refuses overlaps, disconnected islands, mirrored or inactive screens, and stale positions. It does not insert a screen by shifting neighbours out of the way.

## Rotate, rename or disconnect a display

These are under Display Options, then Screen Setup.

- Rotation turns the picture by 90, 180 or 270 degrees, with the same 15 seconds to keep it.
- Rename changes the name in this app only. Leave the field empty to go back to the display's own.
- Disconnect This Display switches one display off without pulling the cable. Its windows move to another screen. The menu then has a Reconnect item, and quitting the app also brings it back. The app refuses to switch off the last visible display, and reconnects one if you unplug the other.

The commands are `bloodier rotate DISPLAY 90`, `bloodier name DISPLAY "Left"`, `bloodier disconnect DISPLAY` and `bloodier reconnect`. If the app is killed while a display is disconnected, open it again or run `bloodier reconnect`.

## Mirror or extend a display

Mirroring is disabled in macOS guests. WindowServer aborted while cloning a virtual display in a macOS 26.6.2 guest, ending the login session. BloodierDisplay hides mirror actions and refuses mirror and unmirror commands when it detects a VM or cannot confirm a physical Mac. This guard does not change how other apps or System Settings handle mirrors.

On physical Macs, the app also refuses mirror changes involving its own virtual screen, in either direction. That combination has not been tested on physical hardware. Other eligible displays can still mirror each other.

On the source display, open Display Options, then Mirror Display and select the receiving screen. In the CLI, `bloodier mirror 1 2 --dry-run` previews showing display 1 on display 2. `bloodier unmirror 2 --dry-run` previews extending the desktop again. Remove the flag to try either change. The same 15-second confirmation applies. macOS can require a mirror connection, in which case Stop Mirroring is unavailable.

## Show a window or display in a floating window

Choose Tools, then Picture in Picture. macOS asks which window or display to share, and a live copy opens in the corner. Drag it anywhere, resize it from an edge, and it stays above other windows on every Space.

While it is open, the same menu can do more:

- Crop asks you to drag a box over the part to keep. Show All of It goes back.
- Fill another display with the picture, flip it left to right or rotate it. A flipped display is what a teleprompter needs.
- Frames a Second goes from 60 down to 5. Fewer frames use less of the processor.
- Hide the pointer, show something else or stop.

The app sees only what you pick, through Apple's own chooser, so it needs no screen recording permission. macOS shows its purple sharing badge on the window meanwhile. Keep the app in Applications for this. macOS sometimes refuses to share with an app that runs from another folder, and the app then says so.

`bloodier pip` opens the chooser. `crop`, `whole`, `flip`, `rotate`, `pointer`, `window`, `15fps` and `stop` control an open picture, and a display ID fills that display.

## Add virtual screens

Virtual Screens, under Tools, adds a desktop that no monitor shows. It stays until you disconnect it or quit. You can have four. Pick a preset or enter one or more modes in Custom. For example, `1280x800@60, 1024x640@60` offers two sizes. Use `1440x900@60 2x` for HiDPI. Enter the largest size first and use the same scale for each mode. The menu remembers the last custom input. Once connected, choose Connect When the App Opens to get the same screens back each time.

`bloodier virtual 1440x900@60:2x` adds one while the app is open and prints its ID. `bloodier disconnect DISPLAY` removes it.

This experimental feature uses private macOS APIs. The app disconnects a new screen if connecting it changes the main display, starts mirroring or fails to produce the requested mode. If macOS drops one, choose Remove Offline Virtual Screen before reconnecting.

The virtual desktop has no viewing window or stream. Move windows back before disconnecting. BloodierDisplay moves its dialogs to another available screen if they open on its virtual desktop. Making the virtual screen primary can still put other apps' windows out of view.

## Prevent sleep

Prevent Sleep, under Tools, can keep the Mac and displays awake while BloodierDisplay is open or while a specific display is connected. Rules start off and are saved locally. Clear All Sleep Rules also removes rules for disconnected screens. Quitting releases the app's requests without changing macOS power settings.

If macOS cannot report the connected screens, the previous sleep setting stays in effect. Retry Sleep Rules appears if the app could not read the displays or apply the saved rules.

## Let displays follow a rule

These are under Tools, Automation, and start off.

- Move Brightness Together moves the others when you change one, with a slider, a key or the Mac's own light sensor. Same Level copies the percentage. That is not the same light, because each panel has its own maximum. Keep the Difference moves them by the same amount instead. Click a display in the list below to leave it out. Displays that only have software dimming never take part.
- Built-in Display Off with a Monitor switches a MacBook's own screen off while a monitor is connected. It comes back when you unplug the monitor or quit. A virtual screen doesn't count as a monitor.
- Put Displays Back in Place keeps one arrangement for each set of displays, such as home and office. It returns when you connect that set again and when the app opens. If a display comes back with another size, it stays at the edge it was on.
- Dark Mode in a Dark Room reads the Mac's light sensor every 10 seconds. Dark Mode turns on at 15 lux or less and off at 60 lux or more. One lamp in the evening gives about 30, where nothing changes, so a shadow doesn't flip it. A choice you make by hand stays until the light changes. The lid must be open.
- Let Links Control Displays accepts links from other apps, such as `bloodierdisplay://brightness/1/50`, which does the same as `bloodier brightness 1 50`. Any web page can open a link, so leave this off unless you use it. Links cannot add sizes, send raw monitor codes or start a program.

The command is `bloodier automation same-brightness on`, with `built-in-off`, `arrangement`, `dark-room` or `links` for the others. `bloodier automation same-brightness difference` keeps the difference, and `bloodier automation same-brightness DISPLAY off` leaves one display out. `bloodier automation` lists what is on, and the light in the room in lux.

## Choose keyboard shortcuts

All shortcuts start off. Under Tools, Keyboard Shortcuts, choose Control-Option-Command or Control-Shift-Command for an action or use All Shortcuts. Record Other Keys takes any combination with at least two modifier keys, or a function key. The app reserves neither Control-Shift-Command-3 nor Control-Shift-Command-4, leaving those keys for macOS screenshots. The minus and equals key positions adjust brightness by five percentage points, or the step you choose. The comma, full stop and slash positions change or mute a monitor's volume. The left and right bracket positions give larger text and more space. B blacks out a display and brings it back. M opens the app's menu. Number keys 1 to 5 recall the corresponding favourite. These are physical US keyboard positions. A conflicting shortcut is unavailable and can be changed or switched off.

Every action changes the display under the pointer. To change that, choose Display to Control in the same menu, then With the Active Window or Main Display.

To use the Mac's own brightness keys, leave the switch on in the welcome window or turn on Use Mac Brightness Keys in the same menu. While a display needs them, the keys move the chosen display by the same step and show the app's bar. That is an external display macOS cannot adjust, or a screen that goes past 100%, such as a MacBook Pro's. With no such display, and on the lock screen, macOS keeps the keys.

This needs no permission. The app asks each connected keyboard to send its brightness keys as F14 and F15, using the same setting as Apple's `hidutil`, and claims those two keys like any other shortcut. It never reads other keys. F14 and F15 on a larger keyboard work too. Only plain presses are claimed. Presses with a modifier key still go to macOS, so Shift-Option still changes the brightness in small steps.

The app keeps other key changes, such as a remapped Caps Lock, and removes only its own when you turn the choice off or quit. After a crash the keys still work on the built-in display, because macOS treats F14 and F15 as brightness keys. Opening the app again, reconnecting the keyboard or restarting the Mac clears what is left. The choice shows as unavailable if another app holds F14 or F15, or if a keyboard refuses the change. macOS refuses it when another app also remaps letters or numbers on that keyboard.

A brightness change from a key, a shortcut or a menu level shows a small bar near the bottom of that screen with its name and level, then fades. A sun marks hardware brightness and a circle filled on the left marks software dimming. Contrast changes from the menu use the same bar and say so. A new size shows the display's name and the size. The bar ignores clicks, never takes focus and skips its animations when Reduce Motion is on.

The app registers only enabled shortcuts, while the menu app runs. No key logger or polling service is needed.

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
bloodier size DISPLAY --json
bloodier brightness DISPLAY --json
bloodier contrast DISPLAY --json
bloodier input DISPLAY --json
bloodier favourite DISPLAY --json
bloodier menu --json
```

Replace `DISPLAY` with an ID from `list`. A name or its beginning works too, such as `dell`, and so do `main`, `built-in` and the display's UUID. Capitals, spaces and hyphens don't matter. If a name fits two displays, the command stops and asks for the ID. IDs can change when you reconnect a monitor, so names are better in scripts.

Use a mode ID from that display's `modes` output. Refresh rates in JSON are in millihertz.

`bloodier list --watch` prints the list again after each change, such as a monitor being connected. It waits without using the processor until you press Control-C.

Most commands that change something accept `--dry-run`, which checks the request and shows the result without applying it. The others refuse it and change nothing. `bloodier help` lists everything, and `bloodier --version` shows the version.

Exit codes are 0 for success, 1 for unavailable or failed, 2 for an invalid command and 3 for a reverted change.

## Use it from an AI tool

`bloodier mcp` lets an AI tool run these commands for you, through the [Model Context Protocol](https://modelcontextprotocol.io/). Add it to the tool's settings as a local server:

```json
{
  "mcpServers": {
    "bloodierdisplay": {
      "command": "/Applications/BloodierDisplay.app/Contents/MacOS/bloodier",
      "args": ["mcp"]
    }
  }
}
```

The tool starts and stops it, and talks to it directly, without a network port. It can do what the command line can, except add or remove sizes, save or load settings and wait for changes with `list --watch`. It could switch a display off or change its input, so use a tool that asks you before it acts.

## Choose what the menu shows

Show in Menu, under App Options, hides the parts you don't use, from Arrange Displays to Monitor Controls. They keep working from the keyboard and the command line.

Show Icon in Menu Bar hides the icon. To get the menu then, open the app again or use the Open This Menu [shortcut](#choose-keyboard-shortcuts).

Reset All Settings clears every choice, including these. The last line of App Options is the version, which a bug report needs.

## Save your settings to a file

App Options has Save Settings to a File and Load Settings from a File. Loading replaces every choice you have now. Most choices belong to one display and do nothing for another, so on a Mac with other displays only the general ones count.

The commands are `bloodier settings save FILE` and `bloodier settings load FILE`. The file is an ordinary property list. The app itself keeps its choices in the macOS preference domain `io.github.mcdays94.bloodierdisplay`.

## Memory and processor use

The app builds its menu when you open it and releases the items when it closes. It reads a list of modes only for a display whose modes you need. A one-shot timer runs during a change confirmation or while the brightness bar shows. Nothing polls in the background, with one exception. Dark Mode in a Dark Room, if you turn it on, reads the light sensor every 10 seconds, which takes 0.05 ms. Picture in picture uses the processor only while it is open.

At rest the app holds 14 MB. An app that does nothing but show a menu bar icon holds 12 MB, so nearly all of that is macOS. With the menu open it reached 28 MB, and ten openings did not add to that. In heavy use it reached 35 MB and settled at 31 MB.

From a copy of the source, `make measure` reports file sizes and the cost of reading the layout and building the menu once.

## Uninstall

1. Turn off Open at Login in App Options if you turned it on.
2. If you added sizes for a monitor, connect it and choose Remove Added Sizes in Display Options.
3. Choose Quit BloodierDisplay. This gives the brightness keys back to macOS.
4. Move the app to the Trash.
5. To remove saved settings, run `defaults delete io.github.mcdays94.bloodierdisplay` in Terminal.
