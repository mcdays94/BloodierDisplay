# Security

Report a vulnerability through [private reporting](../../security/advisories/new), not a public issue. Only the latest release gets fixes.

The app runs as your user, asks for no macOS permission and opens no network connection. These parts deserve the closest look:

- [The two commands that run as root](src/extra_sizes.blood) when you add or remove sizes. They write or delete one file and contain only IDs and base64 text made by the app. macOS asks for the password.
- [Commands sent to monitors](src/backlight.blood). The menu offers only what a monitor says it has. `bloodier vcp` can send any code.
- [The brightness key change](src/media_keys.blood), which uses the same setting as Apple's `hidutil`.
- [The local message port](src/backlight_dimming.blood) that lets the command line tool change dimming, the picture and picture in picture through the running app. Any program running as you can use it.
- [Links](src/links.blood). Off until you turn them on, because any web page can open one. A fixed list of commands is accepted, without adding sizes or raw monitor codes.
- [The server for AI tools](src/agent.blood). The tool you choose starts it and talks to it through a pipe. It runs the same commands as the terminal, except those that add or remove sizes or save or load settings.
- [Picture in picture](src/capture.blood). Apple's own chooser hands over one window or display. The app never saves or sends the picture.
