<div align="center">

<img src="mac/Spill.svg" width="120" alt="BloodierDisplay icon, a monitor with blood running off the screen">

# BloodierDisplay

Brightness, contrast, inputs, resolutions and layout for every display on your Mac.<br>
A small menu bar app, written entirely in [Blood](https://blood-lang.org/).

![macOS 15 or later](https://img.shields.io/badge/macOS-15_or_later-b5061f?style=flat-square&labelColor=1a1014)
![Apple silicon](https://img.shields.io/badge/Apple_silicon-only-b5061f?style=flat-square&labelColor=1a1014)
![393 KB](https://img.shields.io/badge/program-393_KB-b5061f?style=flat-square&labelColor=1a1014)
[![MIT licence](https://img.shields.io/badge/licence-MIT-b5061f?style=flat-square&labelColor=1a1014)](LICENSE)

[Install](#install) · [Guide](docs/guide.md) · [What's missing](#whats-missing) · [Contributing](CONTRIBUTING.md)

<p><img src="docs/images/menu.webp" width="820" alt="The BloodierDisplay menu with two displays, brightness sliders, and Monitor Controls open to show contrast and the monitor's inputs"></p>

</div>

> [!NOTE]
> Version 0.1 is experimental. It has been tested on one MacBook Pro and one Dell monitor over HDMI. If you try it on something else, [tell me what happened](../../issues/new/choose).

## What it does

<table>
<tr>
<td width="50%" valign="top">
<img src="docs/images/brightness.webp" alt="A bar near the bottom of the screen reading DELL P2725HE, 65%"><br>
<b>Your Mac's brightness keys work on external monitors.</b><br>
Put the pointer on a screen and press. The bar names the screen it changed.
</td>
<td width="50%" valign="top">
<img src="docs/images/resolution.webp" alt="The resolution list for a monitor, grouped into HiDPI and standard sizes"><br>
<b>Pick a resolution and refresh rate.</b><br>
The old one comes back after 15 seconds unless you keep the new one.
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/identify.webp" alt="A large number 4 on screen above the name DELL P2725HE"><br>
<b>See which screen is which.</b><br>
Then drag the numbered rectangles in the menu to rearrange them.
</td>
<td width="50%" valign="top">
<img src="docs/images/welcome.webp" alt="The welcome window listing two displays, with switches for brightness keys and opening at login"><br>
<b>One window to set up, no permissions to grant.</b><br>
Nothing changes until you choose Done.
</td>
</tr>
</table>

It also does this:

- Changes contrast and switches input on monitors that accept commands over the cable (DDC).
- Dims the picture in software when a monitor has no brightness control.
- Mirrors a display or extends the desktop again.
- Saves five favourite resolutions per display, with optional keyboard shortcuts.
- Adds a temporary virtual screen.
- Keeps the Mac awake, always or while a chosen display is connected.
- Runs from the [command line](#command-line), with JSON output for scripts.

## What it costs your Mac

| On a MacBook Pro | BloodierDisplay 0.1 |
| --- | --- |
| Program | 393 KB, or about 1 MB with the icon |
| Memory | 13 MB at rest, about 30 MB after you open the menu |
| Processor | 0.0% when idle |
| macOS permissions | None |
| Network connections | None |
| Third-party code | None |

Measured with macOS 27.0.1. The [test log](docs/testing.md) has the details.

## Install

You need a Mac with Apple silicon and macOS 15 or later.

1. Download the zip from the [latest release](../../releases/latest) and move BloodierDisplay to Applications.
2. Open it. macOS will block it the first time, because the app isn't signed with a paid Apple developer account.
3. Go to System Settings > Privacy & Security, scroll down and choose Open Anyway.
4. Choose Done in the welcome window.

No icon in the menu bar? The bar is probably full. Open the app again and its menu appears in the middle of the screen.

### Build it yourself

This needs Apple's command line tools. It skips the warning above.

```sh
curl -fsSL https://blood-lang.org/install.sh | sh
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/mcdays94/BloodierDisplay.git
cd BloodierDisplay
make build
open target/BloodierDisplay.app
```

## Command line

The app and the `bloodier` command are the same file. [Set up the command](docs/guide.md#use-the-command-line), then:

```console
$ bloodier list
1  Built-in Retina Display · Main  1512 × 982 HiDPI · 120 Hz  [54] at (0, 0)  Brightness 59%
4  DELL P2725HE  1920 × 1080 · 100 Hz  [44] at (1512, 0)  Brightness · DDC 100%

$ bloodier brightness 4 65
$ bloodier input 4 usb-c
$ bloodier set 4 1024x576@60:2x --dry-run
```

Run `bloodier help` for the full list.

## What's missing

[BetterDisplay](https://github.com/waydabber/BetterDisplay) does far more. If you need HDR or XDR brightness, picture in picture, EDID changes, colour controls, display groups or audio, use that. The [parity tracker](docs/parity.md) lists what BloodierDisplay has and what is left.

I haven't tested DisplayPort, USB-C, docks, DisplayLink or two external monitors at once. Intel Macs aren't supported.

## How it works

macOS has no public way to set a monitor's hardware brightness or add a virtual screen, so those parts use private Apple APIs. An update to macOS can break them. If a monitor doesn't answer, the app falls back to software dimming and says so.

These helped me work out the undocumented parts:

- [MonitorControl](https://github.com/MonitorControl/MonitorControl) for DDC on Apple silicon
- [nriley/brightness](https://github.com/nriley/brightness) for the built-in display
- [Alin Panaitiu](https://notes.alinpanaitiu.com/Decoding-monitor-EDID-on-macOS/) for reading a monitor's identity

## Contributing

Results from other monitors help most right now. There's an [issue form](../../issues/new/choose) for that. For code, start with [Contributing](CONTRIBUTING.md).

[MIT licence](LICENSE). BloodierDisplay is an independent project. It isn't affiliated with or endorsed by BetterDisplay or Kodeon Software.
