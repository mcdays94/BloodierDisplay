# Test log

What was tested, on what, and what was not. Results apply to the build they name. The [parity tracker](parity.md) shows which features exist.

Everything here ran on one Mac (Mac17,7) with macOS 27.0.1 and one Dell P2725HE over HDMI, or in a macOS 26.6.2 guest where stated. Simulated tests do not show that a device works.

## Physical HDMI checks

30 December 2026, build 7357b1e9, macOS 27.0.1, Mac17,7. Two active displays: the built-in panel stayed primary and a Dell P2725HE was connected over HDMI. Only the Dell was targeted. It finished at its original 1920 × 1080, 100 Hz, 100% hardware brightness, with no dimmer, test shortcuts or test favourite left active.

- CoreGraphics and the CLI agreed on all 87 modes. The menu offered 44. All 43 alternatives, including nine HiDPI modes, matched the requested ID, logical size, pixel dimensions and refresh rate during live previews and returned to the original mode. These readings verify macOS configuration, not the physical panel's frame delivery.
- Tested Revert, Escape, Return, unattended timeout and terminating the preview process. Keep retained 1600 × 900 at 60 Hz after process exit. Recalling a favourite and reverting kept that timing. Recalling it again and choosing Keep restored the original timing. The built-in mode, origin and primary status matched before, during and after the checks.
- Independent VCP 0x10 reads confirmed hardware brightness at 75%, 50%, 51%, 80% and 100%. The menu slider changed 100% to 95%. At 75% hardware brightness, choosing 50% software dimming left the hardware at 75%. Removing the dimmer exposed the original hardware value. A 65% dimmer resized with both standard and HiDPI previews. Quitting removed it.
- The identification badge appeared on the Dell. Shortcut badges showed the correct method and percentage for hardware and software changes, including a press at the top edge. On rapid presses, the previous badge was still fading when the next appeared. Build baea121a fixes this.
- **Intermittent brightness fallback:** during a 1280 × 1024, 75 Hz preview, one query reported software control even with BetterDisplay closed. Two further previews of that mode returned DDC on all 14 reads. A software value of 100% does not establish hardware brightness. Build d71996c8 addresses the likely cause, described in [Shared monitor connection](#shared-monitor-connection).

## Brightness bar

30 December 2026, build baea121a, same Mac and Dell. Earlier results on this page do not cover this build unless repeated here.

- Shortcuts and menu levels showed the correct symbol, level and percentage for DDC and software dimming. Twelve rapid presses updated a single panel. A press during the fade restored full opacity.
- The bar stayed for 1.4 seconds, faded and closed, including while the status menu was open. It did not change the front app. Identify replaced it, and the next change replaced the badge.
- It fitted 800 × 600 and 960 × 540 HiDPI previews and returned to the right position afterwards. White text measured 5.9:1 against the bar over a white window and 19:1 over black.
- Memory did not grow over 300 presses. After five presses it was 16 MB, against 18 MB for the previous badge in one comparison. Idle CPU returned to 0.0%.
- Not checked: Reduce Motion, VoiceOver and full-screen apps.

## First launch and Mac brightness keys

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

## Measured light

30 December 2026, build 637c5037, the first on Blood 0.0.28 and with its permanent app ID. Same Mac and Dell, HDMI, in a dark room. The MacBook sat open below the Dell. Its ambient light sensor measured the light while a plain white window filled the Dell. No camera was used. The built-in display stayed at 43% in every reading.

| Dell | Set from the command line | Set with the brightness keys |
| --- | --- | --- |
| 100% | 39.2 to 40.2 | 38.3 to 39.7 |
| 50% | 14.0 to 15.5 | 12.9 to 13.5 |
| 5% | 8.1 to 10.3 | 8.1 |

- Values are the sum of three sensor channels, not lux. The Dell showing black read 3.2. Command line levels ran in shuffled order, four times each.
- Ten presses moved the Dell from 100% to 50% and nine more to 5%. The same number of presses brought it back. Holding a key moved it from 100% to 65% in about a second. With no press, neither the level nor the light changed.
- The keys were posted as F14 and F15. A finger on the keyboard is still to be tested.

## Shared monitor connection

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

## Messages and screen numbers

30 December 2026, build d71996c8, same Mac and Dell. Identify, favourite and error messages use the same glass and fade as the brightness bar.

- Screen numbers appeared centred on both displays, from the menu and the command line. Messages appeared low on the display they concern. All were readable over a photo, white and black.
- A message, the brightness bar and Identify replaced each other. Only one kind was on screen at a time.
- Each stayed for two seconds, faded and closed. The command line exits after 2.3 seconds, once the fade ends.
- Not checked: Reduce Motion, VoiceOver and full-screen apps.

## Contrast and input

30 December 2026, build 50473950, same Mac and Dell. Contrast was changed on the monitor and returned to 75%. Input changes were made later that day from the command line, on builds 50473950 and 6f8dbf47. The second differs only in one message.

- The Dell listed USB-C, DisplayPort and HDMI in its capability text, and reported HDMI as the input in use. Choosing HDMI again changed nothing.
- Monitor Controls opened in 0.29 seconds the first time, which includes reading that text. The main menu makes no extra request to the monitor. The built-in display has no such submenu.
- The Dell switched from HDMI to DisplayPort and back, then to USB-C and back. Nothing was connected to either port. It reported the new input about a second after each request and kept answering this Mac over HDMI. macOS kept the display.
- On the way back, the Dell stopped answering and macOS dropped every display for up to a second. The Dell reported HDMI again about three seconds after the request. Positions, mode, brightness and contrast were unchanged.
- A slider drag sent one change, on release. Keyboard levels and scripting identifiers worked. The bar showed Contrast, the monitor's name and the level. Brightness stayed at 100%. With 60% software dimming on, contrast changed and the dimmer stayed.
- Memory stayed at 33 MB over 25 menu selections. Idle CPU was 0.0%. The app is 392,848 bytes, 16 KB more than the previous build.
- Values are read once per opening of the main menu. A change made elsewhere while the menu is open does not show until it opens again.

The previous build could still mistake another app's answer for a missing one when the two asked about different controls. A reply must now match the question and its checksum. Replies to other questions no longer count as failures. This also applies to brightness.

| Another program reads brightness | Contrast changes | Brightness reads | Input lists |
| --- | --- | --- | --- |
| About once a second | 40 of 40 | 40 of 40 | 40 of 40 |
| About three times a second | 60 of 60 | 60 of 60 | 60 of 60 |
| Without a break | 38 of 40 | 40 of 40 | 33 of 40 |

- Not checked: an input change from the menu, switching to a port with another computer on it, a monitor without a capability text, and other connections.

## Guest checks

The [Pro checklist](pro-parity.md) maps the vendor's paid capabilities. The first independent tests used BloodierDisplay 0.1.0 in a macOS 26.6.2 arm64 guest. One tester compared BetterDisplay 5.1.1 and the other compared 5.4.2. The results below distinguish guest coverage from work on real displays.

On 30 December 2026, build fe109dba completed the overnight run on an Apple Virtual display. All 37 alternative modes timed out to the original mode. The same menu process completed 24 rounds of menu, dimming and command checks. On build 1785921d, the confirmation and a shortcut conflict alert both appeared on the visible display when a virtual desktop was primary.

Build 7357b1e9 fixes a clipped confirmation on 400 × 300 and 512 × 321 desktops. Both buttons fit in all 37 alternative modes, and choosing Revert restored 1512 × 949 HiDPI each time. The 15-second timeout restored that mode even when the status menu was open at 400 × 300. The overnight measurements do not apply to this later build.
