# Security

Report a vulnerability through [private reporting](../../security/advisories/new), not a public issue. Only the latest release gets fixes.

The app runs as your user, asks for no macOS permission and opens no network connection. These parts deserve the closest look:

- [Commands sent to monitors](src/backlight.blood). Only brightness, contrast and input are allowed.
- [The brightness key change](src/media_keys.blood), which uses the same setting as Apple's `hidutil`.
- [The local message port](src/backlight_dimming.blood) that lets the command line tool dim a screen through the running app. Any program running as you can use it.
