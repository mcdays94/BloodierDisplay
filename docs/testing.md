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

## Size slider

30 December 2026, build 8bf450d4, same Mac and Dell over HDMI at 100 Hz.

- The Dell's slider has six stops: 960 × 540, 1024 × 576, 1280 × 720, 1344 × 756, 1600 × 900 and 1920 × 1080. All six applied from the command line in about 0.5 seconds each and stayed after the command ended. Position and brightness did not change.
- At 1344 × 756, macOS reported the same signal to the monitor as before the change, 1920 × 1080.
- With the slider, the display changed about 0.1 seconds after release. The menu stayed open, and its heading, lists and map showed the new size. This also worked from a menu open on the Dell.
- VoiceOver's increment action and both shortcuts moved one stop. At the end of the range, a message says so.
- Opening the app put a saved size back within about two seconds. So did a simulated disconnect of 3 seconds and one of 0.4 seconds. A size chosen in another program was left alone and became the remembered one.
- The built-in display lists five stops. They were read, not applied.
- The app is 409,856 bytes. Building the menu used 12.6 MB at its peak. After many menus the app held 32 MB, with idle CPU at 0.0%.
- Not checked: pulling the cable, logout, sleep, other monitors, and refresh rates such as 59.94 Hz. The Left and Right arrow keys do not move the slider.

## Added sizes

30 December 2026, build 93b91050, same Mac and Dell over HDMI at 100 Hz, macOS 27.0.1. Except where noted, a test copy without the password step wrote to a folder I had made writable. Nothing else in that copy differed.

- Adding 58 sizes took the slider from 6 stops to 62, from 944 × 531 to 1920 × 1080 in steps of 16 points. macOS dropped the two smallest. The command took about 2 seconds, with the monitor out of the display list for about 1.
- Seven of the added sizes applied from the command line, at 100 Hz. The slider applied two more by mouse, and VoiceOver's increment and decrement moved three stops at a time.
- Adding and removing three times in a row kept the size, position and brightness. Removing them at 1488 × 837 moved the Dell to 1600 × 900.
- A saved size of 1488 × 837 came back when the app opened. After the cable was pulled and plugged back in, the Dell returned at 1648 × 927 with a new display ID.
- With the Dell set to portrait, the same file gave 62 portrait sizes, from 531 × 944 to 1080 × 1920.
- The app refused to touch a file it had not written.
- On 31 December, the finished build did both steps from the command line with macOS's own password window. Removing deleted the file and left no empty folder in `/Library`. Adding brought back all 62 sizes from a file owned by root. The menu's own button has been checked only in the test copy.
- To see that the slider scales the picture without changing the signal, a window with a square of 160 × 160 points, lines of text and one-pixel stripes stayed on the Dell while six mouse drags moved the slider. The square measured 102.0 mm at 944 × 531 and 50.2 mm at 1920 × 1080, with four sizes in between that agreed. The signal stayed at 1920 × 1080, 100 Hz. These come from the picture macOS drew and the panel's width, not from a photo.
- If the app is killed in the moment between disconnecting and reconnecting, macOS leaves the monitor off. An early version waited 1.5 seconds there, and a forced stop showed this. The app now makes the two calls back to back.
- The app is 426,688 bytes. Later builds use less memory, as [Size and memory](#size-and-memory) shows.
- Not checked: a restart with the file in place, a monitor that macOS ships its own file for, two monitors of one model, a Mac with one screen, and other monitors.

## Picture and extra brightness

31 December 2026, same Mac and Dell. These changes use the colour table macOS applies on the way to the panel. The checks read that table back. No instrument measured the colours.

- Extra dimming, contrast, gamma, warmth and the three colours gave the expected table on the Dell. Setting them back to the middle restored the original one exactly.
- They survived a change of size. A forced stop of the app gave the normal picture back at once.
- Blackout worked from the menu and the command line, was refused for the last visible display, and was not remembered.
- Extra brightness on the built-in display raised the power its panel drew from 1.71 W at 0% to 2.76 W at 50% and 3.6 W at 100%, with the same picture on it. The Dell has no spare range, so it has no such slider.
- Screenshots do not include any of these changes.

## Screen setup and rules

31 December 2026, same Mac and Dell.

- The Dell turned to 90° and back from the command line. With no answer, it turned back by itself after 15 seconds.
- A colour profile, a reference preset on the built-in display, Dark Mode, Night Shift and True Tone were each changed, read back and restored.
- Disconnecting and reconnecting the Dell in software kept its size and position. After a forced stop with a display disconnected, opening the app brought it back.
- With Same Brightness on, a change on either display moved the other. A later check found that the Dell did not always follow the built-in display. See [Brightness, places and rules](#brightness-places-and-rules).
- With Built-in Display Off on, the built-in screen went off while the Dell was connected. It came back within about a second when the Dell went away, and rested again when the Dell returned. The Dell was removed in software, not by pulling the cable.
- A virtual screen came back when the app opened.
- Not checked: the HDR switch, because this Dell has no HDR, and closing the lid.

## Colour mode

31 December 2026, same Mac and Dell over HDMI, 1600 × 900 HiDPI at 100 Hz.

- The Dell offered YCbCr 4:4:4 at limited range, which macOS had chosen, and RGB at limited and full range.
- After choosing RGB at full range, the display hardware reported RGB. Size, position and brightness did not change.
- With no answer, the old mode came back after 15 seconds. With Keep, the choice was saved.
- After each software disconnect, macOS chose YCbCr again and the app put RGB back about two seconds after the monitor returned. An earlier version did this only the first time, because the app still read the old mode.
- After four tries within about a minute, the app waits. A monitor that drops out at every change then can't flicker without end.
- Not checked: sleep, DisplayPort, HDR signals and other monitors.

## Picture in picture

31 December 2026, same Mac and Dell, build 758a56b5.

- Apple's chooser opened without a permission question. A window on the Dell appeared in the corner within about a second.
- Flip, rotate, resize, fill the other display, hide the pointer, stop, the red button and closing the source all worked. Afterwards the app used no processor time.
- The app used 3 to 4% of one processor core while the source window moved.
- A window that never changes was chosen eight times in a row from a copy of the app outside my project folder. All eight showed the picture. From inside the project folder, macOS refused about half of the attempts. Its capture service may read only apps in Applications, and it logged the refusals. The app then closes the empty window and says what to do.
- Not checked: protected video, and filling a second external monitor.

## Recorded shortcuts, links and AI tools

31 December 2026, same Mac and Dell.

- The recorder refused Command-C and took Option-Command-K. That shortcut then moved the Dell from 100% to 95%. The keys were posted, not pressed.
- The volume shortcuts sent the right codes, and the Dell accepted them. It has no speakers.
- With links off, a link did nothing. With links on, it did the same as the command.
- A test client connected to `bloodier mcp` and made 12 calls, including wrongly shaped ones and commands it must refuse. Each got an answer in 165 to 430 ms.

## Brightness, places and rules

31 December 2026, same Mac and Dell.

- The Dell did not follow a change on the built-in display. The app waited for a notice that macOS had stopped sending. After the fix, with Keep the Difference and 57 points between the two, setting the built-in display to 30% and then 10% moved the Dell to 87% and 67%. One key press on the Dell moved both down by five. With Same Level, both showed 35%. A display left out stayed where it was.
- A Dell at −25% kept its extra dimming when the built-in display was turned down, and lost it when that was turned up.
- The Dell's slider went below its own 0%. At −13% the Dell reported 0% and the Mac's colour table held the picture at 61%.
- On the MacBook Pro's own screen, the slider was dragged to 125%, 110%, 100% and 90%. The screen stayed at its own 100% for the first three, with extra brightness at 100%, 40% and 0%. Shortcuts crossed 100% both ways. With the Dell disconnected, so did the Mac's brightness keys, posted and not pressed. Extra brightness ended within a second and a half when another program turned the screen down, and when the app opened with the screen already lower.
- With Put Displays Back in Place on, the Dell returned to its saved place about two seconds after a software disconnect, after a change of size and when the app opened. Removing it was simulated, not done by pulling the cable.
- A saved arrangement that could not be restored stayed saved, also after a change of size. A position kept by hand replaced it.
- Dark Mode in a Dark Room uses a live reading from the light sensor. The first version read a value that macOS leaves at zero. Below 15 lux it turned Dark Mode on. In a test copy that takes every room for a bright one, Dark Mode went off after 24 seconds. Turned on again by hand, it stayed on.
- Automatic Brightness was switched off and on, and macOS reported the same.
- Hide the Notch changed the built-in display from 1512 × 982 to 1512 × 945 and back, from the menu and the command line.

## Arrangement, virtual screens and names

31 December 2026, same Mac and Dell.

- Dragging the Dell's rectangle placed it 200 points below the top of the built-in display. With no answer it went back after 15 seconds. A second drag snapped to the centre, 41 points down. A third was kept with the button. `bloodier move` placed it at 120 and −80 points.
- Four virtual screens ran at once, each with its own size and rate. Two of them came back when the app opened. A fifth was refused.
- `bloodier list --watch` printed a new list when a virtual screen came and went. It used no measurable processor time while waiting, and 8.3 MB.
- Commands accepted `dell`, `main`, `built-in`, a UUID and a renamed display with accents and symbols. An input was renamed from the menu and the command line.
- All settings were saved to a file and loaded back, from the menu and the command line.

## Picture, keys and menu

31 December 2026, same Mac and Dell.

- Fewer Colours at 4 steps left 4 levels in the Dell's colour table, which normally has 1,024. Invert Colours reversed the table. Both went back to the exact original.
- Cropping a picture in picture gave exactly the box that was drawn. A flipped and a turned picture gave the right part too.
- While a test window moved, the picture used 38.8 ms of processor time a second at 60 frames, 32.5 at 30, 10.0 at 15 and 3.8 at 5.
- Display to Control was tried with the pointer on one display and the active window on the other. The keys changed the right display each time.
- The new shortcuts opened the menu and blacked out the Dell. The keys were posted, not pressed.
- With three parts hidden, the menu had 213 items instead of 484. With the icon hidden, opening the app again still gave its menu.

## Screens that go away

31 December 2026, same Mac and Dell. Reviews of the code found these faults. Each was fixed and then tried on the displays. Displays were removed in software, not by pulling a cable.

- With the built-in screen switched off by the app, the Dell was removed too. The built-in screen came back about a second later. It did the same with one of the app's dialogs open, and the dialog moved to it.
- A saved entry for a display that no longer exists kept every display from reconnecting. Now the Dell came back in 0.25 seconds and the entry was dropped.
- A display that returns under another number no longer leaves a Reconnect command behind.
- After a forced stop with the Dell switched off, opening the app brought it back in half a second.
- An entry for a built-in screen now stays when macOS doesn't know that screen, as may happen with the lid closed. The app then asks you to open the lid.
- A virtual screen made by another program no longer counts as a visible display. Beside one, the app refused to switch off or black out the built-in screen, and Built-in Display Off with a Monitor left it on.
- With the Dell's slider at −25%, a higher level from the command line, the Brightness Level menu and Move Brightness Together each ended the extra dimming. On the built-in screen, choosing 60% ended extra brightness.
- A size chosen in another program was remembered the next time the menu opened.
- With red, green and blue all at 0, the Dell kept its normal colours. Saved picture settings can't make a screen fully dark.
- Two kept virtual screens came back when the app opened. When one could not be made, the other came back and both stayed saved.
- Not checked: closing the lid, and AirPlay, Sidecar and DisplayLink screens. macOS may mark those as virtual too, and the app would then not count them as visible. The mark was only seen on macOS 27.

## Size and memory

31 December 2026, build 0dd137ee, opened normally and measured with both displays connected.

| | Result |
| --- | --- |
| Program | 445,152 bytes |
| Icon | 732,480 bytes |
| Memory at rest | 13.5 MB |
| Highest memory, with the menu open | 27.6 MB |
| Memory after opening the menu ten times | 24.5 MB |
| Processor time at rest | 11 ms a minute before the menu was first opened, 31 ms after, or 0.02% and 0.05% |

- An empty menu bar app written the same way held 12 MB. A plain menu of 30 lines added 10.5 MB to it and 11.3 MB to this app. Nearly all of that is colour tables macOS makes and keeps.
- Build a7aa7fdb, a few hours older, used 34 ms a minute after its menus. In a 30-second sample it was asleep except while it answered another app that asks which windows are open. Those answers are the processor time above.
- After 240 more changes of size, brightness and warmth from the command line and 18 more menus, that build held 31 MB, with a peak of 34.6 MB. The second half of those changes added nothing.
- Before the app drew its own sliders, the menu peaked at 228 MB. AppKit's slider was the cause.
- `make verify` passed, with 218 tests and 496 menu items compared.

## Guest checks

The [Pro checklist](pro-parity.md) maps the vendor's paid capabilities. The first independent tests used BloodierDisplay 0.1.0 in a macOS 26.6.2 arm64 guest. One tester compared BetterDisplay 5.1.1 and the other compared 5.4.2. The results below distinguish guest coverage from work on real displays.

On 30 December 2026, build fe109dba completed the overnight run on an Apple Virtual display. All 37 alternative modes timed out to the original mode. The same menu process completed 24 rounds of menu, dimming and command checks. On build 1785921d, the confirmation and a shortcut conflict alert both appeared on the visible display when a virtual desktop was primary.

Build 7357b1e9 fixes a clipped confirmation on 400 × 300 and 512 × 321 desktops. Both buttons fit in all 37 alternative modes, and choosing Revert restored 1512 × 949 HiDPI each time. The 15-second timeout restored that mode even when the status menu was open at 400 × 300. The overnight measurements do not apply to this later build.
