# Building Astfin2 0.4.0 for FX08

[Source tree](astfin2-0.4.0/) · [FX08 example configuration](fx08.config) · [Driver walkthrough](README.md) · [Archive changes](ARCHIVE.md)

**Verified here:** compilation of the host configuration utility, generation of the FX08 configuration and expansion of the package versions and output paths. The cross-build, image packaging and boot have not been verified. This is the reference FX08 target. It does not include a verified port for the four dual-channel Si32260 modules.

## 1. Prepare a Linux workspace

Use a disposable x86 Linux VM with a non-root user. Build on a native Linux filesystem with symlinks and executable bits. Use a short path without spaces. On Debian or Ubuntu, install these starting dependencies in the VM.

```bash
sudo apt-get update
sudo apt-get install build-essential libncurses-dev bison flex gawk patch \
  wget subversion git file bc gzip bzip2 tar unzip coreutils zlib1g-dev
git clone https://github.com/hai-hn/fpga-engineer-portfolio.git
cd fpga-engineer-portfolio/projects/08-blackfin-ip-pbx/software/astfin2-0.4.0
```

## 2. Configure the FX08 target

Run from the source root, beside the top-level Makefile. The archived `config/.config` is a different file. The top-level menu defaults to PR1 and the archive lacks a root `.defconfig`. Start with the supplied example in a fresh checkout.

```bash
make -C config conf
cp ../fx08.config .config
./config/conf -o Config.in
test -s .config.cmd
grep -E '^ASTFIN_(FX08|PACKAGE_(UCLINUX_DIST|ZAPTEL|ZAPTEL_FX08|ZAPTEL_IP04_SPI_SPORT|ZAPTEL_OSLEC|ASTERISK))=y$' .config
```

Expect seven matching lines. To review options interactively, run `make menuconfig`, select **Target Architecture → FX08 Analog PBX**, keep **Default Settings** and save. For this configuration the Zaptel driver uses SPORT to emulate a secondary SPI bus. Confirm the FX08 selection again after saving.

To recreate the example from defaults instead of copying it, run the following in a clean source tree with the host utility built. This overwrites the working configuration.

```bash
printf 'ASTFIN_FX08=y\n' > .config
yes '' | timeout 10 ./config/conf -o Config.in
```

The legacy utility expects newline responses. Redirecting stdin from an empty file can cause repeated prompts. The optional menu frontend needs ncurses headers. If the compiler rejects the legacy probe in config/Makefile, use the line-oriented method above.

## 3. Restore external dependencies

The archive supplies build recipes, drivers, patches and board files. It depends on additional upstream archives. Review the links before running make. Several recipes use historical HTTP and SVN services. Restore trusted, checksum-verified copies from a known build cache and use local mirrors for obsolete URLs. Avoid executing unverified downloaded tools.

| Recipe | Expected input for the example |
|---|---|
| [Toolchain](astfin2-0.4.0/package/toolchain/toolchain.mk) | On x86-64, blackfin-toolchain-08r1-8.x86_64.tar.gz and blackfin-toolchain-uclibc-default-08r1-8.x86_64.tar.gz |
| [uClinux](astfin2-0.4.0/package/uClinux-dist/uClinux-dist.mk) | uClinux-dist-2008R1-RC8.tar.bz2 |
| [Asterisk](astfin2-0.4.0/package/asterisk/asterisk.mk) | asterisk-1.4.21.2.tar.gz |
| [Zaptel](astfin2-0.4.0/package/zaptel/zaptel.mk) | zaptel-1.4.9.2.tar.gz with OSLEC enabled. The other branch selects 1.4.10.1. |

The default download directory is `dl/`. The list above covers core inputs only. Check optional packages such as Asterisk GUI, OSLEC and sSMTP for separate downloads or SVN checkouts. Run the following to inventory the recipes.

```bash
mkdir -p dl
grep -nE '(_SITE|_SOURCE|_BIN_[AB])[[:space:]]*[:?+]?=' package/*/*.mk
```

## 4. Build and package

After restoring dependencies, run the following in Bash on x86-64. The legacy makefile tests `uname -i`, which may return `unknown`. The explicit `HOST_ARCH=64bit` selects the x86-64 host packages. Use a single job to preserve the legacy package order. The world target sets up the toolchain environment, kernel tree, root filesystem and selected packages. The second packages the image.

```bash
set -eo pipefail
make -j1 HOST_ARCH=64bit world 2>&1 | tee ../fx08-world.log
make -j1 HOST_ARCH=64bit image 2>&1 | tee ../fx08-image.log
dir=build_fx08/image_fx08
test -s "$dir/uImage"
test -s "$dir/uImage-md5"
file "$dir/uImage"
sha256sum "$dir/uImage" "$dir/uImage-md5"
```

Inspect both logs even after a successful exit. The image rule ignores errors from a nested make invocation. Use a clean workspace to avoid stale images. The MD5 suffix is a legacy packaging convention.

## 5. Before hardware testing

Verify SDRAM capacity, flash geometry, bootloader offsets and the line-interface hardware against the actual board. Configure unique credentials privately and review network services. The supplied account templates are sanitized. Keep the legacy system isolated. No flash commands are provided because the production board configuration is unconfirmed.
