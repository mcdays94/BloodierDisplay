<div align="center">

<img src="mac/Spill.svg" width="120" alt="BloodierDisplay icon, a monitor with blood running off the screen">

# BloodierDisplay

Make text larger or fit more on any display, and control its brightness, inputs and layout.<br>
A small menu bar app, written entirely in [Blood](https://blood-lang.org/).

![macOS 15 or later](https://img.shields.io/badge/macOS-15_or_later-b5061f?style=flat-square&labelColor=1a1014)
![Apple silicon](https://img.shields.io/badge/Apple_silicon-only-b5061f?style=flat-square&labelColor=1a1014)
![445 KB](https://img.shields.io/badge/program-445_KB-b5061f?style=flat-square&labelColor=1a1014)
[![MIT licence](https://img.shields.io/badge/licence-MIT-b5061f?style=flat-square&labelColor=1a1014)](LICENSE)

[Install](#install) · [Guide](docs/guide.md) · [What's missing](#whats-missing) · [Contributing](CONTRIBUTING.md)

<p><img src="docs/images/menu.webp" width="820" alt="The BloodierDisplay menu, with Size and Brightness sliders for two displays, next to the same Dell monitor at 1280 × 720 with larger text and at 1920 × 1080 with more space"></p>

</div>

> [!NOTE]
> Version 0.1 is experimental. It has been tested on one MacBook Pro and one Dell monitor over HDMI. If you try it on something else, [tell me what happened](../../issues/new/choose).

## What it does

<table>
<tr>
<td colspan="2" valign="top">
<picture>
<source media="(prefers-reduced-motion: reduce)" srcset="docs/images/slider-still.webp">
<img src="docs/images/slider.webp" alt="The Size slider moving towards Larger text and back, while the windows on a Dell monitor grow from 1920 × 1080 to 1152 × 648 and shrink again">
</picture><br>
<b>Make everything larger or smaller with one slider.</b><br>
The monitor stays at its full resolution while the slider moves, and every size is sharp, because macOS draws it at double resolution. Add More Sizes gives external monitors finer steps, from 6 sizes to 62 on this Dell.
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/brightness.webp" alt="A bar near the bottom of the screen reading DELL P2725HE, 65%"><br>
<b>Your Mac's brightness keys work on external monitors.</b><br>
Put the pointer on a screen and press. The bar names the screen it changed.
</td>
<td width="50%" valign="top">
<img src="docs/images/inputs.webp" alt="Monitor Controls open in the menu, with contrast and sharpness sliders and the inputs USB-C, DisplayPort and HDMI"><br>
<b>Use the monitor's own controls.</b><br>
Contrast, sharpness, colour, volume and input, on monitors that accept commands over the cable (DDC).
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/picture-in-picture.webp" alt="A floating window showing a live copy of another window with a drop of blood in it"><br>
<b>Keep one window in view with picture in picture.</b><br>
Float a window or a whole display, turn or flip it, or fill another display with it.
</td>
<td width="50%" valign="top">
<img src="docs/images/identify.webp" alt="A large number 5 on screen above the name DELL P2725HE"><br>
<b>See which screen is which.</b><br>
Then drag the numbered rectangles in the menu to rearrange them.
</td>
</tr>
<tr>
<td width="50%" valign="top">
<img src="docs/images/resolution.webp" alt="The resolution list for a monitor, grouped into HiDPI and standard sizes"><br>
<b>Pick an exact resolution and refresh rate.</b><br>
The old one comes back after 15 seconds unless you keep the new one.
</td>
<td width="50%" valign="top">
<img src="docs/images/colour-mode.webp" alt="The Colour Mode menu, offering YCbCr and RGB at limited or full range"><br>
<b>Choose RGB or YCbCr.</b><br>
Colour Mode sets the signal your Mac sends and puts it back when you reconnect. It has the same 15 seconds.
</td>
</tr>
</table>

It also does this:

- Goes past 100% on the same slider and keys, on screens with range to spare such as a MacBook Pro's.
- Warms, dims, inverts or corrects the picture on any display, or blacks one out.
- Moves the brightness of your displays together, at the same level or keeping the difference. With macOS's automatic brightness on, monitors then follow the light in the room.
- Puts displays back in place when you reconnect them, and switches the built-in one off while a monitor is connected.
- Turns Dark Mode on in a dark room.
- Rotates, renames, mirrors or disconnects a display, and sets its colour profile or Apple reference preset.
- Hides the notch on a MacBook.
- Saves five favourite resolutions per display.
- Takes keyboard shortcuts you record yourself, for size, brightness, volume, blackout and favourites.
- Adds up to four virtual screens, and can bring them back each time the app opens.
- Keeps the Mac awake, always or while a chosen display is connected.
- Hides the parts of its menu you don't use, and saves all your choices to a file.
- Runs from the [command line](#command-line), from links, or through an [AI tool](docs/guide.md#use-it-from-an-ai-tool).

The [guide](docs/guide.md) covers each one.

## What it costs your Mac

| On a MacBook Pro | BloodierDisplay 0.1 |
| --- | --- |
| Program | 445 KB, or 1.2 MB with the icon |
| Memory | 14 MB at rest, 35 MB at most in heavy use |
| Processor | 0.06% or less when idle |
| macOS permissions | None. Adding sizes asks for a password |
| Network connections | None |
| Third-party code | None |

Measured with macOS 27.0.1. The [test log](docs/testing.md) has the details.

## Install

You need a Mac with Apple silicon and macOS 15 or later.

1. Download the zip from the [latest release](../../releases/latest) and move BloodierDisplay to Applications.
2. Open it. macOS will block it the first time, because the app isn't signed with a paid Apple developer account.
3. Go to System Settings > Privacy & Security, scroll down and choose Open Anyway.
4. Choose Done in the welcome window. Nothing changes until you do.

<p><img src="docs/images/welcome.webp" width="560" alt="The welcome window listing two displays, with switches for brightness keys and opening at login"></p>

No icon in the menu bar? The bar is probably full. Open the app again and its menu appears at the top of the screen.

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
1  Built-in Retina Display · Main  1512 × 982 HiDPI · 120 Hz  [54] at (0, 0)  Brightness 43%
5  DELL P2725HE  1600 × 900 HiDPI · 100 Hz  [239] at (1512, 0)  Brightness · DDC 100%

$ bloodier signal 5
* 1  YCbCr 4:4:4 · Limited Range · 8-bit
  2  RGB · Limited Range · 8-bit
  3  RGB · Full Range · 8-bit

$ bloodier size dell larger
$ bloodier brightness dell 65
$ bloodier warmth built-in 80
$ bloodier input dell usb-c
```

A display answers to its number or its name. Run `bloodier help` for the full list.

## What's missing

[BetterDisplay](https://github.com/waydabber/BetterDisplay) does more. If you need TV control over the network or HDMI-CEC, colour filters (LUTs), EDID replacement, audio processing or groups of displays, use that. The [parity tracker](docs/parity.md) lists what BloodierDisplay has and what is left.

I haven't tested HDR, volume, DisplayPort, USB-C, docks, DisplayLink or two external monitors at once. Intel Macs aren't supported.

## How it works

macOS has no public way to set a monitor's hardware brightness, change its colour mode, add a virtual screen or list and add every sharp size a monitor can show, so those parts use private Apple APIs. An update to macOS can break them. If a monitor doesn't answer, the app falls back to software dimming and says so.

These helped me work out the undocumented parts:

- [MonitorControl](https://github.com/MonitorControl/MonitorControl) for DDC on Apple silicon
- [nriley/brightness](https://github.com/nriley/brightness) for the built-in display
- [Alin Panaitiu](https://notes.alinpanaitiu.com/Decoding-monitor-EDID-on-macOS/) for reading a monitor's identity

## Contributing

Results from other monitors help most right now. There's an [issue form](../../issues/new/choose) for that. For code, start with [Contributing](CONTRIBUTING.md).

[MIT licence](LICENSE). BloodierDisplay is an independent project. It isn't affiliated with or endorsed by BetterDisplay or Kodeon Software.
