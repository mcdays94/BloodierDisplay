# What's in and what's out

BloodierDisplay is a fun project. It sticks to the core of a display app, in a program of 445 KB, and leaves the rest out on purpose.

## In

| | What you get | Tried on |
| --- | --- | --- |
| Size | One slider from larger text to more space. Finer steps for external monitors. | Built-in display and Dell |
| Brightness | One slider and the Mac's own keys for every display. It goes below a monitor's own 0%, and past 100% on XDR screens. | Built-in display and Dell |
| Monitor controls | Contrast, colour levels, sharpness and input over the cable. | Dell |
| Picture in picture | A window or a whole display, floating or filling another display. | Dell |
| Virtual screens | Up to four desktops with no monitor. | Mac |
| Layout | Arrange, rotate, rename and disconnect displays. They go back in place when you reconnect them. | Built-in display and Dell |
| Picture | Warmth, dimming, contrast, inverted colours and blackout. RGB or YCbCr. | Built-in display and Dell |
| Control | Shortcuts you record, a command line, links and a server for AI tools. | Mac |

The [guide](guide.md) explains each one and the [test log](testing.md) says how it was checked. All of it ran on one MacBook Pro and one Dell P2725HE over HDMI.

## Out

These aren't bugs or a backlog. If you need one, [BetterDisplay](https://github.com/waydabber/BetterDisplay) probably has it.

- **Intel Macs.** Apple silicon only.
- **DisplayLink docks, and the HDMI port of an M1 Mac or M2 Mac mini.** They need their own way to talk to the monitor.
- **TVs and receivers.** No HDMI-CEC and no control over the network.
- **Sound.** A monitor's own volume is in. Software volume, equalisers and meters are out.
- **Making colour profiles.** You can choose a profile. You can't make, edit or collect them here, and there are no LUTs, sharpening or filter windows.
- **Tricking the hardware.** No replaced EDID, forced HDR, extra refresh rates or rounded corners.
- **Measuring light.** No nits, calibration or outside sensors.
- **Dressing up macOS.** No wallpapers, screen savers, logo lights or notch widgets.
- **Shortcuts app and Control Center.** Both need Swift, and this app is all Blood.
- **A settings window.** Everything is in the menu.

## Up for grabs

I'd like these, and I'd be happy if you built one. The file is where to start.

- **The Mac's volume keys on a monitor with speakers.** My test monitor has none. [media_keys.blood](../src/media_keys.blood)
- **Typing your own size.** Today you choose from the steps the app adds. [extra_sizes.blood](../src/extra_sizes.blood)
- **Groups of displays that change together.** One rule moves every display you leave in it. [rules.blood](../src/rules.blood)
- **Hardware I don't have.** HDR monitors, DisplayPort, USB-C, docks, two external monitors at once and mirroring. A [monitor report](../../../issues/new/choose) counts too.
- **Anything that makes it bloodier.**

A good addition is small, does one thing and keeps the program near its size. Something from the Out list can still get in if it's tiny and fun.
