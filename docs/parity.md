# BloodierDisplay Parity Tracker

Target: the macOS 26 and 27 feature set in the [BetterDisplay 5.4.2 release listing](https://github.com/waydabber/BetterDisplay), including [free and Pro capabilities](https://betterdisplay.pro/guide/licensing/free-and-pro-features/). This is an independent implementation. The reference app is not required at runtime.

## Implemented workflows

A dry run exercises selection and validation, not a live configuration change. Simulated tests do not establish device support.

The [Pro checklist](pro-parity.md) maps the vendor's paid capabilities. The first independent tests used BloodierDisplay 0.1.0 in a macOS 26.6.2 arm64 guest. One tester compared BetterDisplay 5.1.1 and the other compared 5.4.2. The results below distinguish guest coverage from work on real displays.

On 30 December 2026, build fe109dba completed the overnight run on an Apple Virtual display. All 37 alternative modes timed out to the original mode. The same menu process completed 24 rounds of menu, dimming and command checks. On build 1785921d, the confirmation and a shortcut conflict alert both appeared on the visible display when a virtual desktop was primary.

Build 7357b1e9 fixes a clipped confirmation on 400 × 300 and 512 × 321 desktops. Both buttons fit in all 37 alternative modes, and choosing Revert restored 1512 × 949 HiDPI each time. The 15-second timeout restored that mode even when the status menu was open at 400 × 300. The overnight measurements do not apply to this later build.

### Physical HDMI checks

30 December 2026, build 7357b1e9, macOS 27.0.1, Mac17,7. Two active displays: the built-in panel stayed primary and a Dell P2725HE was connected over HDMI. Only the Dell was targeted. It finished at its original 1920 × 1080, 100 Hz, 100% hardware brightness, with no dimmer, test shortcuts or test favourite left active.

- CoreGraphics and the CLI agreed on all 87 modes. The menu offered 44. All 43 alternatives, including nine HiDPI modes, matched the requested ID, logical size, pixel dimensions and refresh rate during live previews and returned to the original mode. These readings verify macOS configuration, not the physical panel's frame delivery.
- Tested Revert, Escape, Return, unattended timeout and terminating the preview process. Keep retained 1600 × 900 at 60 Hz after process exit. Recalling a favourite and reverting kept that timing. Recalling it again and choosing Keep restored the original timing. The built-in mode, origin and primary status matched before, during and after the checks.
- Independent VCP 0x10 reads confirmed hardware brightness at 75%, 50%, 51%, 80% and 100%. The menu slider changed 100% to 95%. At 75% hardware brightness, choosing 50% software dimming left the hardware at 75%. Removing the dimmer exposed the original hardware value. A 65% dimmer resized with both standard and HiDPI previews. Quitting removed it.
- The identification badge appeared on the Dell. Shortcut badges showed the correct method and percentage for hardware and software changes, including a press at the top edge. On rapid presses, the previous badge was still fading when the next appeared. Build baea121a fixes this.
- **Intermittent brightness fallback:** during a 1280 × 1024, 75 Hz preview, one query reported software control even with BetterDisplay closed. Two further previews of that mode returned DDC on all 14 reads. A software value of 100% does not establish hardware brightness. Build d71996c8 addresses the likely cause, described in [Shared monitor connection](#shared-monitor-connection).

### Brightness bar

30 December 2026, build baea121a, same Mac and Dell. Earlier results on this page do not cover this build unless repeated here.

- Shortcuts and menu levels showed the correct symbol, level and percentage for DDC and software dimming. Twelve rapid presses updated a single panel. A press during the fade restored full opacity.
- The bar stayed for 1.4 seconds, faded and closed, including while the status menu was open. It did not change the front app. Identify replaced it, and the next change replaced the badge.
- It fitted 800 × 600 and 960 × 540 HiDPI previews and returned to the right position afterwards. White text measured 5.9:1 against the bar over a white window and 19:1 over black.
- Memory did not grow over 300 presses. After five presses it was 16 MB, against 18 MB for the previous badge in one comparison. Idle CPU returned to 0.0%.
- Not checked: Reduce Motion, VoiceOver and full-screen apps.

### First launch and Mac brightness keys

30 December 2026, build 318ad391, same Mac and Dell. The app was opened normally and held no macOS permission. This replaces the earlier key filter, which needed one. The keys were posted as F14 and F15. Nobody pressed a physical key during these checks.

- The welcome window came to the front with both displays, their brightness method and the hidden icon notice. This Mac's menu bar is full. Done and Return saved the choices. Nothing was saved or changed before that.
- With a stand-in app using Lunar's identifier open, the window named it. Its Quit button closed that app and redrew the window without losing a changed switch.
- The built-in keyboard accepted the redirection and read it back, next to two pairs another app had made. Those two were identical after quitting, turning the choice off, Reset, and a crash followed by a new launch. Matching pairs that belonged to another app were left alone.
- Each press moved the display under the pointer by 5%, over DDC on the Dell and natively on the built-in display. A one-second hold moved the Dell from 95% to 60% and stopped on release. macOS did not act on the same press.
- With the app killed, F14 moved the built-in display through macOS. Shift-Option-F14 reached macOS while the app was running.
- Opening the app again showed the whole menu on the pointer's screen. Escape closed it. Cancel in Reset All Settings kept everything. Reset cleared every saved setting and showed the welcome window.
- Memory was 13 MB at idle and 17 to 18 MB after 100 to 500 presses. Idle CPU was 0.0%.
- In a macOS 26.6.2 guest, the ad hoc signed app added and removed its login item, and a new process read both states correctly. The app detected the guest's locked screen.
- Not checked: a physical key press, a second keyboard, a keyboard connected later, unplugging the external display, locking and unlocking while the keys are active, a real login with Open at Login on, a visible menu bar icon, VoiceOver, and macOS 27.3.

### Shared monitor connection

30 December 2026, build d71996c8, same Mac and Dell. Alone, the Dell answered 420 of 420 brightness reads. When two programs asked at once, one collected both answers and the other received a DDC/CI null message. The Dell also dropped changes that arrived while it was answering another program. Earlier builds accepted two null messages before falling back to software, and sent each change once.

The app now asks up to six times while the reply is a null message, with a 20 ms pause to fall out of step with the other program. It sends a change again, at most twice, when the monitor still reports another level. A monitor that returns anything else, or fails the transfer, is not asked more often than before.

| With another program reading without a break | Build 318ad391 | Build d71996c8 |
| --- | --- | --- |
| Reads answered over DDC | 314 of 400 | 594 of 600 |
| Changes confirmed | 37 of 60 | 198 of 200 |

The right-hand counts come from two builds made minutes earlier. Reads have not changed since the first, nor changes since the second.

- In the menu app, 40 of 40 shortcut presses reached the right level while another program read the Dell about every 0.2 seconds.
- A monitor that answers every request with a null message now takes about 0.5 seconds to fall back. No such monitor was available to test.
- The fallback itself was not reproduced during a mode preview, so the link to the original report is an inference.

### Messages and screen numbers

30 December 2026, build d71996c8, same Mac and Dell. Identify, favourite and error messages use the same glass and fade as the brightness bar.

- Screen numbers appeared centred on both displays, from the menu and the command line. Messages appeared low on the display they concern. All were readable over a photo, white and black.
- A message, the brightness bar and Identify replaced each other. Only one kind was on screen at a time.
- Each stayed for two seconds, faded and closed. The command line exits after 2.3 seconds, once the fade ends.
- Not checked: Reduce Motion, VoiceOver and full-screen apps.

### Contrast and input

30 December 2026, build 50473950, same Mac and Dell. Contrast was changed on the monitor and returned to 75%. **The input was never switched.** That path has only simulated tests, because nobody was there to press the monitor's buttons.

- The Dell listed USB-C, DisplayPort and HDMI in its capability text, and reported HDMI as the input in use. Choosing HDMI again changed nothing.
- Monitor Controls opened in 0.29 seconds the first time, which includes reading that text. The main menu makes no extra request to the monitor. The built-in display has no such submenu.
- A slider drag sent one change, on release. Keyboard levels and scripting identifiers worked. The bar showed Contrast, the monitor's name and the level. Brightness stayed at 100%. With 60% software dimming on, contrast changed and the dimmer stayed.
- Memory stayed at 33 MB over 25 menu selections. Idle CPU was 0.0%. The app is 392,848 bytes, 16 KB more than the previous build.
- Values are read once per opening of the main menu. A change made elsewhere while the menu is open does not show until it opens again.

The previous build could still mistake another app's answer for a missing one when the two asked about different controls. A reply must now match the question and its checksum. Replies to other questions no longer count as failures. This also applies to brightness.

| Another program reads brightness | Contrast changes | Brightness reads | Input lists |
| --- | --- | --- | --- |
| About once a second | 40 of 40 | 40 of 40 | 40 of 40 |
| About three times a second | 60 of 60 | 60 of 60 | 60 of 60 |
| Without a break | 38 of 40 | 40 of 40 | 33 of 40 |

- Not checked: a real input change, whether the Dell answers this Mac or stays listed in macOS after one, a monitor without a capability text, and other connections.

### Coverage by workflow

| Workflow | Evidence | Still to check |
| --- | --- | --- |
| Mirror and extend | Simulated Keep, Revert, failed save, adjusted preview and missing display. A virtual mirror ended the guest session in WindowServer. The app blocks mirror changes in guests and excludes its own virtual screen on physical Macs. Simulations cover both endpoints and undo. | Physical mirrors, rollback, disconnect during confirmation and inactive destinations. Never use a guest for live mirroring. |
| Favourite resolutions | Five slots keyed by display UUID. Guest save, restart, recall, rejection of empty slots and clear. | Reconnect a real display, duplicate monitor UUIDs and unavailable timing recovery. |
| Keyboard shortcuts | Guest registration, restart and disable worked. A second Carbon claimant failed while the shortcut was active and succeeded after disable. The revised hit test passed seven positions including both top corners. | Non-US layouts, stacked physical screens and conflicting third-party utilities. |
| Arrange and identify displays | The Dell identification badge and 12 placement dry runs passed. Two guest screens: menu placement, pointer drag, Escape, main display change and Revert. The prompt remained visible when a virtual screen became primary. Three simulated screens exercise snapping and rejected placements. | Physical layout changes, unplug during preview and logout. |
| Brightness per display | Dell HDMI checks above. Live backlight read on one Retina panel. Guest overlay at 40% held 0.6 opacity and followed size and position changes. Simulated DDC packets, range conversion, lost replies, dropped changes and failure handling. | Monitors that share DDC poorly, other connections, Spaces, disconnect and sleep. |
| Contrast and input | Dell HDMI contrast changes above. Input list and current input read from the monitor. Simulated input change with success, silence, refusal and no signal. | A real input change and return, monitors without a list, other connections. |
| Virtual desktop | Four guest presets, including 1440 × 900 with 2880 × 1800 backing. Custom two-size and 120 Hz timings. Verified disconnect and removal on quit. Simulations cover a changed main display, stale callbacks, bounded retries and mirror refusal. | Physical Macs, rendering at the requested cadence, HDR and saved associations. |
| Prevent Sleep | The app acquired and released both idle assertions. A display rule released them on disconnect and reapplied them when the same virtual screen reappeared with a different ID. Simulations cover uncertain display reads, partial acquisition and failed release. | Real idle, sleep and wake on a Mac with no other wake assertions. |
| Discover displays and read current timing | Live read on one internal panel. Both logical and backing sizes, HiDPI and millihertz reported. | Two external displays with identical names, mirroring, reconnect and sleep. |
| Browse modes by resolution and refresh rate | The initial 27-mode guest catalogue missed 11 HiDPI timings. The revised CLI and AppKit lists had 38 modes and matched the reference on IDs, size, density and rate. | Larger physical catalogues, fractional rates and future macOS versions. |
| Preview a mode and revert after 15 seconds | Dell HDMI checks above. All 38 guest selections returned to the original state, including the unchanged selection. Menu Revert, a visible countdown, timeout, focused Escape and Return, Keep across relaunch and process death during a dimmed preview. Simulated driver covers substituted modes and failed recovery. | CLI focus can remain with another app. Check unplug, logout and rollback when neighbouring screens must move. |
| CLI and structured output | Read-only smoke checks for list, modes, menu and dry run. | Command compatibility with the reference, noninteractive automation and persistent display selectors. |

## Remaining work

Each row describes outstanding work, including what is missing from partially implemented features. Check each hardware-dependent path on a compatible device. A menu item alone does not count as support.

| Area | Work to implement | Acceptance example |
| --- | --- | --- |
| [Mode selection](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/display-mode/) | Resolution slider, favourite management beyond five slots, filtering, remembered timings, rotation, variable maximum refresh and extra timings. | A saved favourite returns after reconnect, or shows why the timing is missing. |
| [Brightness](https://betterdisplay.pro/guide/interface-reference/settings/displays/overview/brightness-upscaling-and-dimming/) | Gamma dimming, combined range, black screen, XDR and third-party HDR boost and calibration. | Cross the hardware minimum without a visible jump. Restore prior colour and brightness when disabled. |
| [DDC](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/ddc/) | Expand beyond Apple silicon brightness, contrast and input to general capability detection, channel gains, speaker level, power, custom input names, alternate LG input commands and VCP commands. Check HDMI, adapters, DisplayLink and Intel separately. | Read a value, change it and read it back on the selected panel. A blocked adapter must not affect another display. |
| [Keyboard and feedback](https://betterdisplay.pro/guide/interface-reference/settings/keyboard/) | Volume and mute keys, arbitrary shortcut recording, targeting beyond the pointer display, step sizes, nits, OSD styles, notch and Live Activity support. | Keys target the intended screen and return to macOS afterwards. |
| [Arrangement](https://betterdisplay.pro/guide/interface-reference/app-menu/tools/move-displays/) | Free positioning, insertion that moves neighbours, guides and grid snapping, adaptive anchors, automatic mirroring rules, connect and disconnect, automatic lid and internal panel handling. | Unplug and reattach a monitor and restore its relative position. Never leave the user without a visible recovery path. |
| [Groups](https://betterdisplay.pro/guide/interface-reference/settings/groups/) | Group membership, sync for brightness in nits, image controls, UI size, resolution and layout protection. | A change reaches each group member once, without oscillation or moving unrelated screens. |
| [Scaling and overrides](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/system-configuration/) | Custom scaled modes, flexible HiDPI, native and default dimensions, name overrides, notch and corner handling, TV Night Shift. | Expose a size missing from the original Quartz list and restore the original settings after removing overrides. |
| [Diagnostics and EDID](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/edid/) | Link, tile, compression, DPCD, DSC, CEC and brightness reports. EDID read, export, validation, override and recovery on supported hardware. | Invalid blocks cannot be applied. Removing a valid override restores the original display identity. |
| [Colour](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/image-adjustments/) | RGB and YCbCr encoding, colour depth, range, chroma, HDR selection, ICC profiles, presets, per-mode favourites, retouch, 3D LUTs, sharpening and geometry. | Switching SDR to HDR and back restores the correct profile. Removing a filter restores the source colours. |
| [Virtual screens](https://betterdisplay.pro/guide/interface-reference/settings/displays/overview/create-virtual-screen/) | Add saved definitions, physical association, headless use, multiple screens and HDR. | Reconnect a virtual desktop at the requested size and remove it without orphaning windows. |
| [Streaming](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/streaming/) | Display or window selection, picture in picture, full screen, filter windows, transforms, crop, mirror, teleprompter, portrait Sidecar, frame rate and cursor control. | Handle permission refusal and source closure. Stop releases the capture and windows. |
| [Audio](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/software-audio/) | Audio routing, gain, mute, combined hardware and software controls, meters, equalisation, channel mapping and dynamics. | Change outputs without transferring gain or mute to the wrong device. |
| [Device control](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/) | HDMI-CEC, TV and receiver controls for supported LG, Samsung, Philips and Yamaha devices, remote windows and event commands. | Pair with an explicitly selected device, recover from timeouts and show only supported operations. |
| [Appearance](https://betterdisplay.pro/guide/interface-reference/app-menu/tools/system-colors/) | Ambient sensors and external readings, appearance and Night Shift rules, per-Space wallpapers and screen savers, supported logo lighting. | A noisy light signal does not repeatedly toggle appearance. |
| [Automation](https://betterdisplay.pro/guide/integration/) | [CLI coverage](https://betterdisplay.pro/guide/integration/cli-reference/), JSON commands, Shortcuts, Control Center, URLs, HTTP, MCP, notifications, console and connection or wake events. | UI and automation return the same state and error for the same action. External controls default to off. |
| [App preferences](https://betterdisplay.pro/guide/interface-reference/settings/menu/) | Settings, sidebar, menu customisation, touch, status icon actions, settings export and import, safe mode, accessibility, translations, diagnostics and updates. | Preferences apply per display and survive restart. Optional permissions and login items remain opt-in. |

## Evidence required for parity

Record the build, Mac model, macOS version, panel and connection for every live check. Separate simulated results from device results. Test unsupported hardware and denied permissions as well as successful use. Revisit the reference version before calling the project feature complete.
