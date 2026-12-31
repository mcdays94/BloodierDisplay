# Before a release

A list for whoever cuts the next one. If you only want to contribute, you can skip it.

- Verify an exported source tree with an empty target directory. Include the MIT licence. Check for local paths, private files and stale binaries.
- Test the brightness keys as a normally opened app without any permission. Press and hold a physical key on each keyboard. Compare `hidutil property --get UserKeyMapping` before opening the app and after quitting, turning the choice off, a crash and the lock screen. Another app's pairs must survive. Never post Command with a brightness key or F14 in a test, because macOS uses that to toggle mirroring.
- Test the first launch with a full and an empty menu bar, in light and dark mode, and beside another display app. Test Open at Login across a real login.
- Test menu navigation, accessibility, actual key registration and conflicts. Quit and verify all shortcuts and overlays disappear.
- Check mode, arrangement and mirror previews on two screens. Test Keep, Revert, timeout and disconnect. Verify favourites after a restart and reconnect.
- Switch a monitor to another input and back, from the menu and the command line. Note whether it still answers and whether macOS keeps the display.
- Check native and DDC brightness with real hardware, including a blocked adapter. Confirm no second dimmer appears on failure.
- Measure idle CPU, wakeups and memory on the running app. Repeat menu open and close cycles. Record hardware results in the [test log](testing.md).
- Review private API use and document unsupported configurations. Releases carry an ad hoc signature for now, so macOS blocks a downloaded copy until its owner approves it. Check that the steps in the README still match, from a real download on another Mac.
- Update the [changelog](../CHANGELOG.md), both version keys in [Info.plist](../mac/Info.plist) and `VERSION` in [main.blood](../src/main.blood). Run `make package` and attach the zip and checksum to the release.
- Set the picture GitHub shows for links to [social.png](images/social.png), under Settings > General > Social preview.
