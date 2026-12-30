# Contributing to BloodierDisplay

The app, platform bindings, tests and icon packer use Blood 0.0.23. Keep the app free of handwritten foreign-language sources and third-party runtimes. List individual framework symbols in [package.blood](package.blood). Keep build-only permissions out of the application.

## Source map

- [Command line](src/main.blood), [menu model](src/menu.blood), [AppKit callbacks](src/appkit.blood) and [bindings](src/api.blood).
- [Display model](src/display.blood), [Quartz snapshots and transactions](src/quartz.blood), [mode previews](src/change.blood) and [mirroring](src/mirror.blood).
- [Geometry](src/geometry.blood), [arrangement](src/arrangement.blood) and [drag surface](src/canvas.blood).
- [Brightness policy](src/brightness.blood), [native and DDC transport](src/backlight.blood), [software overlays](src/backlight_dimming.blood), [on-screen level](src/toast.blood) and [bindings](src/backlight_api.blood).
- [Contrast, inputs and the Monitor Controls submenu](src/monitor.blood).
- [Favourites](src/preferences.blood), [keyboard shortcuts](src/keys.blood) and [the Mac's brightness keys](src/media_keys.blood).
- [Welcome window, opening the app again, login item and reset](src/welcome.blood).
- [Menu states and accessibility](src/ux.blood), [virtual screens](src/virtual.blood) and [sleep rules](src/sleep.blood).
- [Exact size and rate selection](src/timing.blood) and [guest mode discovery](src/extended_modes.blood).
- [Icon packer](mac/icon.blood) and [CLI smoke tests](tests/smoke_tests.blood). These run separately and ship no code in the app.

## Before submitting

Run `make verify` in a graphical login on a Mac. Set `BLOOD_NO_VERDICT_CACHE=1` for an uncached test run. Add a failing case for each bug and test both success and failure paths. Run `make measure` before and after performance changes on the same hardware and display layout. Report executable bytes separately from icon bytes.

Keep writes behind explicit actions. Recheck the display identity and expected state before applying changes. Preserve app-only previews, session-only commits and the timed revert. Never substitute a different monitor, timing or brightness method on a failed write.

Use simulated drivers for changes in automated tests. Keep live smoke checks read-only. Report the OS, model, connection, display count, reproduction steps and result for hardware bugs. Remove serial numbers, display UUIDs and personal paths before sharing diagnostics.

## Before a public release

- Verify an exported source tree with an empty target directory. Include the MIT licence. Check for local paths, private files and stale binaries.
- Test the brightness keys as a normally opened app without any permission. Press and hold a physical key on each keyboard. Compare `hidutil property --get UserKeyMapping` before opening the app and after quitting, turning the choice off, a crash and the lock screen. Another app's pairs must survive. Never post Command with a brightness key or F14 in a test, because macOS uses that to toggle mirroring.
- Test the first launch with a full and an empty menu bar, in light and dark mode, and beside another display app. Test Open at Login across a real login.
- Test menu navigation, accessibility, actual key registration and conflicts. Quit and verify all shortcuts and overlays disappear.
- Check mode, arrangement and mirror previews on two screens. Test Keep, Revert, timeout and disconnect. Verify favourites after a restart and reconnect.
- Switch a monitor to another input and back, from the menu and the command line. Note whether it still answers and whether macOS keeps the display.
- Check native and DDC brightness with real hardware, including a blocked adapter. Confirm no second dimmer appears on failure.
- Measure idle CPU, wakeups and memory on the running app. Repeat menu open and close cycles. Record hardware results in the [parity tracker](docs/parity.md).
- Review private API use and document unsupported configurations. The local ad hoc signature is for development. Sign and notarise any public binary separately, then verify the distributed archive on another Mac.
