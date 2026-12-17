# Zynq PBX software — ZedBoard reference build

[System architecture](../) · [Build configuration](configs/zynq_pbx_defconfig) · [Dialplan](fs-overlay/etc/asterisk/extensions.conf)

This is a proposed ARM Linux port for an isolated lab. The target is a **ZedBoard**. The custom PBX core board needs its own boot configuration, DDR initialization, device tree and PL interface before deployment.

## Source choices

- [BondMachine ZedBoard example](https://github.com/BondMachineHQ/bondmachine_zedboard_buildroot_example/tree/1d62c985e642de6f47bd71d4fca836263d33fcce) supplies the external-tree and filesystem-overlay approach. The accelerator bitstream, accelerator device tree and default credentials are excluded.
- The board settings derive from [Buildroot 2025.02 zynq_zed_defconfig](https://github.com/buildroot/buildroot/blob/2025.02/configs/zynq_zed_defconfig) ([license](https://github.com/buildroot/buildroot/blob/2025.02/COPYING)). This version provides a [cross-build recipe for Asterisk 20.11.1](https://github.com/buildroot/buildroot/blob/2025.02/package/asterisk/asterisk.mk), PJSIP and SQLite. The overlay enables the FX08 demo call flows. The defconfig adds GSM support for the audio prompts.
- The [Astfin2 FX08 dialplan](../../08-blackfin-ip-pbx/software/astfin2-0.4.0/package/persistent/fx08/persistent/etc/asterisk/extensions.conf#L136-L147) supplies the application behavior. The original Asterisk 1.4 build flags target Blackfin. This project rebuilds the applications with Buildroot for ARM.

| Extension | Application | Expected behavior after local provisioning |
|---|---|---|
| 600 | Playback and Echo | Play the introduction, loop audio until the caller presses #, then play the closing prompt and hang up. |
| 8500 | VoiceMailMain | Prompt for mailbox access. A working mailbox requires a private PIN and writable voicemail storage. |

## Build

Use an unprivileged Linux account and a fresh output directory. Install the [Buildroot host prerequisites](https://buildroot.org/downloads/manual/manual.html#requirement). From this software directory run:

```sh
git clone --depth 1 --branch 2025.02 https://github.com/buildroot/buildroot.git "$HOME/buildroot-2025.02"
./build.sh "$HOME/buildroot-2025.02" configure
./build.sh "$HOME/buildroot-2025.02" build
```

The configure step resets the output configuration to the project defaults. The build step preserves an existing configuration. The script checks package selection and, after compilation, verifies the Asterisk binary, selected modules, dialplan and `out/images/sdcard.img`. Building needs network access or a populated Buildroot download cache.

## Lab validation

Root login is disabled by default. For an isolated bench, provision a private local console login in the output configuration using Buildroot menuconfig before building. Keep credentials out of Git. Start Asterisk manually with `asterisk -cvvv`. At the Asterisk console check:

```text
dialplan show pbx-lab
core show application Echo
core show application VoiceMailMain
pjsip show transports
```

PJSIP binds to loopback. The overlay includes no endpoints, trunks or mailboxes. For a call test, provision an authenticated endpoint in the pbx-lab context on an isolated interface, restrict access to the test client and configure a test mailbox locally. Verify the demo sound files and writable storage before dialing. Review any remaining Buildroot sample configuration before enabling network access.

## Hardware boundary

The dialplan supports a software test without an analog line card. Astfin's wcfxs, Zaptel and SPORT DMA code is Blackfin-specific. Analog calling still requires the Zynq PCM/TDM and control drivers, a DAHDI or equivalent Asterisk channel interface, and a verified mapping of slots to Si32260 channels. The legacy web GUI and hardware-specific startup scripts are excluded.

Only shell syntax and the extension-to-application mapping have been checked here. The ARM cross-build, SD boot, SIP calls and analog path remain untested.
