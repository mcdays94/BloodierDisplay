# BloodierDisplay Pro Parity Checks

The [BetterDisplay comparison](https://betterdisplay.pro/guide/licensing/free-and-pro-features/) lists 43 rows marked Pro on 29 December 2026. Some rows cover multiple actions. The table maps the paid rows, not a feature-completion percentage. A paid control can be available in the vendor's 14-day trial. A working CLI alone does not establish access to Pro actions.

## Pro scope

| Area | Rows | Behaviour to compare |
| --- | ---: | --- |
| [Streaming](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/streaming/) | 11 | Capture windows or groups, choose cadence, exclude the pointer, render video effects, use picture-in-picture or full screen, position, rotate, crop and reflect. Include portrait Sidecar. |
| [Colour](https://betterdisplay.pro/guide/licensing/free-and-pro-features/) | 8 | LUT conversion and application, compositor adjustments, advanced software adjustments and warmth, five ICC favourites, SDR/HDR profile changes and forced HDR. |
| [Groups](https://betterdisplay.pro/guide/interface-reference/settings/groups/) | 6 | Membership, filter and size matching, image and luminance sync, measured nits, resolution sync and [adaptive positioning](https://betterdisplay.pro/guide/interface-reference/settings/groups/group/layout-protection/). |
| [Brightness](https://betterdisplay.pro/guide/interface-reference/settings/displays/overview/brightness-upscaling-and-dimming/) | 5 | Test table, Metal and direct XDR boost paths separately. Verify calibration and third-party HDR output. |
| [Display management](https://betterdisplay.pro/guide/tutorials/fully-scalable-hidpi-desktop/) | 5 | Continuous HiDPI, connection changes, [mirror setup and recovery](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/mirroring/), configuration recovery and EDID replacement. |
| [Virtual desktops](https://betterdisplay.pro/guide/interface-reference/settings/displays/virtual-screen/) | 3 | Match and associate a panel, customise geometry, test high refresh and HDR. |
| [Other paid controls](https://betterdisplay.pro/guide/licensing/free-and-pro-features/) | 5 | External lux inputs, advanced [key bindings](https://betterdisplay.pro/guide/interface-reference/settings/keyboard/shortcuts/), audio processing, custom integration/DDC commands and [sleep rules](https://betterdisplay.pro/guide/interface-reference/app-menu/tools/displays-and-virtual-screens/). |

The [comparison notes](https://betterdisplay.pro/guide/licensing/free-and-pro-features/) distinguish free arrangement from paid grid options. Basic shortcuts, resolution selection, presets for virtual displays, standard DDC, diagnostics and the automation transports are free. Paid operations still require access through those transports. The checks below include free prerequisites. Resolution favourites are not the five paid colour-profile slots.

## How to record a result

Partial means a narrower path exists. Absent means the [menu](../src/menu.blood), [commands](../src/main.blood) and [platform bindings](../package.blood) lack the corresponding operation. Checkboxes track full end-to-end coverage. A test of one operation does not complete a row.

For a device check, record build, macOS version, Mac model, panel, connection and observed result on [macOS 26 and 27](parity.md#bloodierdisplay-parity-tracker). Follow the [test rules](../CONTRIBUTING.md#before-submitting). Omit identifiers and personal paths. Test permission denial and revocation separately from missing hardware. Keep simulated results and dry runs separate from physical changes.

## Modes and display configuration

Guide to check: [display modes](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/display-mode/), [system configuration](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/system-configuration/), [EDID](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/edid/).

- [ ] Partial. [Mode choices](../src/menu.blood) use the [Quartz catalogue](../src/quartz.blood) with [additional validated timings in the guest](../src/extended_modes.blood). The [exact selector](../src/timing.blood) matches size, rate and backing pixels. These do not create a continuous range of new HiDPI sizes on a physical display.
- [ ] [Five resolution slots](../src/preferences.blood) store timings per display. Save two rates at one size, restart and reconnect. Recall the correct timing despite a changed mode ID. Reject a missing or ambiguous match. This does not test ICC favourites.
- [ ] Absent. On a recoverable test system, add a HiDPI size missing from the original catalogue. Verify it appears and works. Check native and default dimensions and display name separately. Remove each override and compare with the baseline. Test notch, corner and TV Night Shift settings only on relevant displays.
- [ ] Partial for identity only. [DDC matching](../src/backlight.blood) checks the first 128 EDID bytes. Export, override and recovery are absent. Compare an export with the full EDID including extensions, reject a corrupt block, then remove a valid override and verify the original identity and modes.
- [ ] Absent. Compare link, tile, compression, DPCD, DSC, CEC and brightness diagnostics with a known device configuration. A missing reading must stay unknown rather than appear as zero or disabled.

## Layout, connections and groups

Guide to check: [moving displays](https://betterdisplay.pro/guide/interface-reference/app-menu/tools/move-displays/), [groups](https://betterdisplay.pro/guide/interface-reference/settings/groups/).

- [ ] Partial. [Placement](../src/geometry.blood) snaps a screen to an edge and preserves the other screens' spacing. On three screens, test the missing controls for free placement, grid alignment and insertion between neighbours. Confirm the neighbours move only for insertion. Change resolution and reconnect to test saved anchors.
- [ ] Partial. [Mirror and stop](../src/mirror.blood) use an app-only preview on a confirmed physical Mac. With two different panels, test starting and stopping a mirror. [Revert and the 15-second timeout](../src/appkit.blood) should each restore links, origins and modes. [Keep](../src/quartz.blood) applies only until logout. Unplug during confirmation. If the app cannot verify recovery, it must report that and leave any replacement screen alone.
- [ ] Safety check. [Quartz blocks all mirror phases](../src/quartz.blood) in guests or if host detection fails because WindowServer can abort. On a physical Mac it also excludes the app's virtual desktop as either endpoint, including undo. The physical risk is unverified. Use [simulated cases](../src/feature_tests.blood) for these refusals and mandatory mirrors. Never attempt a live guest mirror or unmirror.
- [ ] Absent. Test automatic mirror rules separately from manual mirroring. On a notebook with an external screen, exercise connect, disconnect and lid transitions. Verify which screen stays usable and how the internal screen returns.
- [ ] Absent. Group two different displays and leave a third out. Change brightness in nits, image settings, UI size and resolution separately. Measure physical luminance rather than comparing percentages. Check each update reaches each member once. Reconnect and verify layout protection.

## Light, colour and device controls

Guide to check: [brightness](https://betterdisplay.pro/guide/interface-reference/settings/displays/overview/brightness-upscaling-and-dimming/), [DDC](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/ddc/), [image adjustments](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/image-adjustments/), [device control](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/), [audio](https://betterdisplay.pro/guide/interface-reference/settings/displays/display/device-control/software-audio/).

- [ ] Partial. [Brightness](../src/brightness.blood) selects a method. The menu app's [overlay](../src/backlight_dimming.blood) stops at 10%. Combined range, gamma and blackout are absent. Cross the hardware minimum in both directions without a jump. Check recovery from gamma dimming and blackout. A failed hardware write must not add another dimmer.
- [ ] Absent. Compare calibrated luminance before, during and after a boost on Apple XDR and third-party HDR panels separately. Check an SDR-only display rejects the boost. Verify brightness and colour after disable and wake.
- [ ] Partial. The [Apple silicon DDC path](../src/backlight.blood) permits luminance, [contrast and input](../src/monitor.blood), VCP 0x10, 0x12 and 0x60. An input change has only been simulated. On a uniquely matched external panel, test an input change, RGB gains, speaker level, power and custom VCP controls individually. Verify the panel response. Repeat through HDMI, a dock and a blocked adapter. Treat Intel and DisplayLink as separate unknowns. Never redirect a failed request to another monitor.
- [ ] Absent. On a display and link with known signal options, verify encoding, depth, range and chroma at the receiver. Switch SDR to HDR and back. Check the correct profile, preset and favourites return for each mode.
- [ ] Absent. Use a colour chart and grid to check retouching, 3D LUTs, sharpening and geometry one at a time. Bypass each adjustment and compare with the original.
- [ ] Absent. Test HDMI-CEC separately from network remotes. For each applicable LG, Samsung, Philips or Yamaha device, verify pairing where required, command targeting, event actions, refusal and timeout. Confirm the other receiver stays unchanged.
- [ ] Absent. With two audio outputs, change route, mute and gain. Verify hardware and software gain independently and together. Check meters, equalisation, channel mapping and dynamics with a known signal. Switching outputs must not transfer settings.

## Virtual displays and capture

Guide to check: [virtual screens](https://betterdisplay.pro/guide/interface-reference/settings/displays/overview/create-virtual-screen/), [streaming](https://betterdisplay.pro/guide/interface-reference/app-menu/device-menu/streaming/).

- [ ] Partial. The [virtual desktop](../src/virtual.blood) offers one session-only desktop. Guest checks covered four presets, HiDPI backing pixels, a custom two-size list, a reported 120 Hz timing, disconnect and cleanup on quit. No physical panel refresh was measured. Physical association and HDR remain absent. Guest mirror restrictions apply.
- [ ] Absent. [Quartz snapshots](../src/quartz.blood) store configuration, not video. Deny capture access, then grant it and select a window or display. Confirm only that source appears in picture-in-picture, full screen or a filter window. Close the source, revoke access and stop separately. Check capture and windows end.
- [ ] Absent. With an asymmetric test image, verify crop, rotation, reflection, teleprompter orientation, cursor visibility and frame rate. Test portrait Sidecar on a paired device.

## Controls, automation and sleep

Guide to check: [keyboard](https://betterdisplay.pro/guide/interface-reference/settings/keyboard/), [system colours](https://betterdisplay.pro/guide/interface-reference/app-menu/tools/system-colors/), [menu](https://betterdisplay.pro/guide/interface-reference/settings/menu/), [integration](https://betterdisplay.pro/guide/integration/), [CLI](https://betterdisplay.pro/guide/integration/cli-reference/).

- [ ] Partial. [Seven opt-in actions](../src/keys.blood) target the [pointer display](../src/keys.blood). A [brightness bar](../src/toast.blood) names the display and confirms brightness changes. The [Mac's brightness keys](../src/media_keys.blood) move the display under the pointer without a macOS permission. Recording arbitrary shortcuts, volume keys and other step sizes are absent. Test each with a different target and step size. Check that conflicts leave normal keys intact. Verify on-screen feedback, nits, notch and Live Activity variants separately.
- [ ] Absent. Feed fluctuating internal and external light readings into appearance and Night Shift rules. Check changes near a threshold do not cause repeated toggling. Switch Spaces to verify wallpaper and screen saver scope. Check logo lighting only on equipped hardware.
- [ ] Partial. [Menu construction](../src/menu.blood#L147) uses fixed sections. Change per-display visibility and status icon actions, relaunch and compare two displays. Test touch controls on a compatible input device.
- [ ] Partial. [CLI](../src/main.blood) supports selected JSON outputs and dry runs. JSON output alone does not accept structured commands. Compare the same action and error through Shortcuts, Control Center, URLs, HTTP and MCP. Check external control starts disabled.
- [ ] Partial. [Global and display-specific rules](../src/sleep.blood) both acquired the two idle assertions in the guest. Disable, disconnect and quit released the applicable assertions. The rule followed a virtual screen across a display ID change. Other wake locks in the VM prevented an actual idle sleep test.

## What the reference app allowed

The staged 5.4.2 app accepted a relative colour temperature change from neutral to 0.1 and back. The CLI described this control as Pro. Readback proves command acceptance, not a measured colour change. A temporary virtual desktop also accepted two custom sizes. CoreGraphics independently reported 1280 × 800 and 1024 × 640 after switching. The desktop was disconnected and its definition discarded. No licence was entered. The trial's expiry and access to other paid operations were not established.
