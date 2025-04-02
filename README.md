# Custom Target Image Builds - Raspberry Pi 4 - QNX 8.0

## Overview

This project allows QNX developers to build their own custom target images for RaspBerry PI 4.
The default configuration is similar to that of the Quickstart Image, which is available to download from the QNX Software Center (QSC).

This project is different from the existing RaspBerry PI 4 Quickstart image, in that it can be customized to suit your needs.

## Contents

- [Hardware Requirements](#hardware-requirements)
- [Prerequisites](#prerequisites)
- [Getting Started](#getting-started)
- [Flashing the Image](#flashing-the-image)
- [Customization](#customization)
- [Troubleshooting](#troubleshooting)

## <a name="hardware-requirements"></a> Hardware requirements

You'll need:

- Raspberry Pi 4 - 2GB model or higher
- Micro SD card - 8GB or more
- (Optional) USB keyboard
- (Optional) USB mouse
- (Optional) HDMI display and micro HDMI to HDMI cable (or touchscreen and micro HDMI to HDMI and USB dual cable)
- (Optional) USB-TTL converter
- (Optional) Camera

## <a name="prerequisites"></a> Prerequisites

### Linux Utilities

This project can only be built on Linux hosts at the present time, and it requires some utilities to build correctly.

Please run the command below to install required utilities for building successfully (the command below works with Ubuntu Linux hosts):

```bash
sudo apt install cmake git texinfo ninja-build g++ libtool automake pkg-config wget curl unzip imagemagick
```

### QNX Software Development Platform (SDP)

The QNX Software Development Platform (version 8.0.2) and a development license is required to build this project.
If you do not already have these, follow the steps below before proceeding with the steps in the next section:

1. Get a free, non-commercial QNX Software Development Platform 8.0 license at [https://www.qnx.com/getqnx]( https://www.qnx.com/getqnx).
2. Accept and deploy your license.
3. Install the QNX Software Center (QSC). The QSC allows users to install the QNX SDP and pre-built packages.
4. Install the QNX Software Development Platform 8.0.

## <a name="getting-started"></a> Getting Started

1. Clone this repo.

    ```bash
    git clone https://gitlab.com/qnx/custom-target-image-builds/raspberry-pi-4-qnx-8.0.git
    ```

2. Navigate into the project folder.

    ```bash
    cd raspberry-pi-4-qnx-8.0
    ```

3. Export path to the qnxsoftwarecenter_clt executable (modify accordingly to your installation location)

    ```bash
    export QSC_CLT_PATH=$HOME/qnx/qnxsoftwarecenter/qnxsoftwarecenter_clt
    ```

4. Setup the QNX SDP environment to perform the build and export some environment values required for building:

    ```bash
    source ~/qnx800/qnxsdp-env.sh
    ```

    (or point to the location of your installation if different)

5. Create a file called "options_file" and populate it with:

    ```bash
    -myqnx.user
    <username>
    -myqnx.password
    <password>
    ```

   (Replace the placeholders with your qnx.com credentials)

   This file is used to provide your credentials to QNX Software Center (QSC) to install required packages locally for the image build.
   Take care not to share this file with others or commit it to a fork of this project.

Once the above steps are performed, run

```bash
make
```

to build the image.  The first time you build, it will take some time, roughly 30 minutes or longer depending on your Internet connection speed.
Some noteworthy items to be aware of:

- A separate installation of the QNX Software Development Platform (SDP) is installed within the project folder.
The separate SDP installation is also used to build the open source projects integrated into the build.
- Due to the size of asset packages and projects that are downloaded from the Internet, you will likely need approximately 10 GB of free disk space.
- During the build, you will see output from the different integration download and build steps in each of the project subfolders, as the build proceeds.
  This is normal and expected.  Some of the steps seen in the initial build are skipped in later builds,
  because the required artifacts have been downloaded and unpacked in previous builds.

If the build is successful, an image file produced is called 'rpi4.img'.

If the image generation is not successful, refer to the Troubleshooting section below for more details on how to resolve.

## <a name="flashing-the-image"></a> Flashing the Image

The rpi4.img file produced by the build process can be flashed using rpi-imager.

Instructions for doing so are available in the [Getting Started -> Flashing the image to a micro SD card](https://gitlab.com/qnx/quick-start-images/raspberry-pi-qnx-8.0-quick-start-image/-/wikis/Getting-started#flashing-the-image-to-a-micro-sd-card)
section of the wiki for the Quickstart Image.

## <a name="customization"></a> Customization

This project has been designed so that the content integrated into the Raspberry PI 4 image can be modified to suit your needs.

This section will serve as a guide pointing to additional READMEs in the project folders that document the customizations possible:

### Resizing Partitions

> As you customize this project with additional assets and open source software, you may need to increase the size of the **system** partition.
The **data** partition may also need to be resized if assets are integrated into the data partition for users.

The maximum partition sizes are defined in [rpi4.config](rpi4.config).  This line controls the partition sizes:

```bash
OPT_PART_SIZES='70:3072:32000'
```

The first number controls the boot partition size, the second number controls the system partition size and the third number controls the data partition size.
The third size is optional, as the default behavior is to create a data partition that fills the available space.
The numbers represent multiples of 2048 sectors, that are 512 bytes in size, or equivalent to the number of megabytes.
The above sizing is meant to fit on a 32 GB SD card
(the data size partition is slightly too large, but the boot mechanism that creates the file system partitions
ensures that the actual partition size does not exceed what is available on the SD Card).

If you have a larger SD card, such as a 64 GB SD card, you can roughly double the size of the data partition as follows:

```bash
OPT_PART_SIZES='70:3072:62000'
```

and run the build again. If you flash the resulting image to a 64 GB SD Card and boot up a device with the image,
the data partition has roughly double the number of blocks.

Note that increasing either the system partition size or data partition size will not generate a larger overall image size.
Integrating extra content will increase the size of the generated image file proportionally to the size of the extra content integrated.

### Adding / Changing QNX Software Center (QSC) Packages

If you want to customize the project by adding or removing packages installed from QSC, there are some important items to take into account before you try this:

#### qsc_install_packages.list

This file contains the list of packages that are installed at the beginning of the build to setup a local QNX SDP installation for the build.

Adding extra packages should not break the build immediately.
> However, extra steps need to be performed to integrate package contents for additional packages into the image.
See the [snippets](snippets) and [system](system) READMEs for more details on which snippets would have to be updated to integrate the content from new packages.

Removing packages is somewhat tricky because:

- Some packages are essential to build integrity and should never be removed.
  > The following packages should never be removed:

    ```bash
    # Section 8: RaspBerry PI 4-specific packages
    com.qnx.qnx800.bsp.hw.raspberrypi_bcm2711_rpi4/0.0.1.00198T202406181654L
    com.qnx.qnx800.target.pci.hw.bcm2711/3.0.0.02005T202411230033L
    ```

  > Removing the following packages will break Wi-Fi:

    ```bash
    # Section 6:  WI-FI packages
    com.qnx.qnx800.target.net.wpa_supplicant_2.10.iosock/0.0.1.00135T202311191043L
    ```

  > Removing the following packages will break screen functionality
  > (with extra snippet removals, this may be acceptable for advanced users trying to generate an image for a headless RPI 4 operating system):

    ```bash
    # Section 4: Screen / Graphics / HID packages
    com.qnx.qnx800.target.screen.img_codecs/0.0.1.00077T202410011913L
    com.qnx.qnx800.target.screen.device_input_screen/4.0.2.00132T202501161817L
    com.qnx.qnx800.target.screen.screen_utils/4.0.2.00132T202501161817L
    com.qnx.qnx800.target.screen.board.drm/4.0.2.00132T202501161817L
    com.qnx.qnx800.target.screen.board.rpi4/4.0.1.00106T202312020421L
    ```

- If you clean your project and rebuild after removing packages without updating snippets, you will likely encounter warnings of missing files preventing the
image from being created.  The only way to get past this is to find the entries in the snippets for those files and removing them.

> It is highly recommended that no attempt is made to remove QSC packages until you are more familiar with the project,
and understand the purpose of the packages included by default and know how to rollback a change to get back to a stable state.

#### qsc_packages.mk

This Makefile controls installing the local QNX SDP installation for the build, all required QSC packages,
and it builds the base BSP, containing some components needed for the image.

Two of the targets of interest to manage the SDP installation are:

##### clean_qnx800

The target in [qsc_packages.mk](qsc_packages.mk) looks like this:

```bash
clean_qnx800:
    $(QSC_CLT_PATH) -uninstallBaseline $(STAGE_QNX_SDP)
```

Executing this target safely uninstalls the local QNX SDP installation.
If anything goes wrong during the SDP installation or you need to clean it to reinstall with updates, run:

```bash
make clean_qnx800
```

##### qnx800

The target in [qsc_packages.mk](qsc_packages.mk) looks like this:

```bash
$(STAGE_QNX_SDP): $(INSTALL_PACKAGES_LIST) options_file
    $(QSC_CLT_PATH) -mirrorBaseline qnx800 @options_file
    $(QSC_CLT_PATH) -setExperimentalEnabled=true -setPolicy=conservative -destination $(STAGE_QNX_SDP) -importAndInstall $(INSTALL_PACKAGES_LIST) @options_file
```

This target installs a local QNX SDP baseline installation, and then installs the QSC packages required for the image build.

Run:

```bash
make qnx800
```

to execute the target on its own.  Remember to execute the corresponding clean_qnx800 target first to ensure reliable installation.

To learn more about how the QNX Software Center (QSC) Command Line Tool can be used, see the online
[documentation](https://www.qnx.com/developers/docs/qsc/com.qnx.doc.qsc.user_guide/topic/commandline_qsc.html) to learn more about the tool.

### boot

The boot folder contains files that are added to the boot partition.
Its Makefile also downloads required firmware from their source repos on GitHub during the build.

See the [boot](boot) folder README for details regarding some of the customizations possible.

### assets

The assets folder Makefile integrates additional assets such as fonts and icons into the image.
These may be required for the extra applications you may want to integrate into your Raspberry PI 4 image.

See the [assets](assets) folder README for details regarding some of the customizations possible.

### src

The src folder Makefile controls what open source projects are downloaded, built and readied for integration into the image.

See the [src](src) folder README for details regarding some of the customizations possible.

### snippets

The snippets folder contains snippets of build files that are combined with some boilerplate build segments to generate final build files for the three partitions:

- boot
- data, and
- system

generated for the SD card image.

See the [snippets](snippets) folder README for details regarding some of the customizations possible.

### system

The system folder can contain either pre-built binaries or configuration files and assets separate from built or installed binaries.

See the [system](system) folder README for details regarding some of the customizations possible.

## <a name="troubleshooting"></a> Troubleshooting

### Authentication Errors from QNX Software Center

If you see a build failure during QNX Software Center package installation that looks like this:

```bash
/home/devuser/qnx/qnxsoftwarecenter/qnxsoftwarecenter_clt -mirrorBaseline qnx800 @options_file
Info: Mirroring repositories: remote server https://www.qnx.com/swcenter
Info: Generating metadata for dropins-repo.
Info: Generation completed with success [0 seconds].
Info: Generating metadata for seeds-q2-repo-devuser_-www_qnx_com_80_swcenter.
Error: publishing result: Server synchronization failed: Authentication failed, check credentials and try again; 
Error: Failed to synchronize repositories: Failed to retrieve package metadata from seeds-q2-repo-devuser_org-www_qnx_com_80_swcenter
make: *** [qsc_packages.mk:46: /home/devuser/work/raspberry-pi-4-qnx-8.0/qnx800] Error 1
```

it means that an error was made creating the options_file during step 5 of the [Getting Started](#getting-started) section.
Re-read the instructions, correct the information and then run:

```bash
make clean
```

and then run:

```bash
make
```

to restart the build.

### Build QNX SDP Installation Error

In the course of installing the 8.0.2 SDP installation at the beginning of the build, an error in the qsc_install_packages.list file, resulting from customization,
may result in the deletion of the SDP 8.0 installation directory at $HOME/qnx800.
If this happens, please utilize the Verify and Repair functionality of QNX Software Center, as per:

[https://www.qnx.com/developers/docs/qsc/com.qnx.doc.qsc.user_guide/topic/repair_packages.html](https://www.qnx.com/developers/docs/qsc/com.qnx.doc.qsc.user_guide/topic/repair_packages.html)

to repair that SDP installation first.  Before trying the build again, double check the changes made to the qsc_install_packages.list file
and correct the error(s) that triggered this deletion to prevent it from recurring on your next attempt to build the project.

It is recommended that you run:

```bash
make clean
```

and then run:

```bash
make
```

to rebuild the project.

### Missing Prerequisites

Fatal errors might occur during the assets or open source integrations in your first attempt to build if you missed one of the prerequisite steps listed above.

Try the following remedy:

1. Repeat the prerequisite installation commands one more time.

2. Note that on Linux hosts running older Ubuntu distributions, this command may also need to be executed as well:

    ```bash
    sudo apt install python3-distutils
    ```

3. It is recommended that you run:

    ```bash
    make clean
    ```

4. Run:

    ```bash
    make
    ```

to try building the image again.

### Customization Missed Steps

Once you start customizing the project, fatal errors can and will likely happen in the section your are customizing.
As you start adding the steps to integrate new open source projects or assets, especially if you miss a step, or something unexpected occurs as you are trying to
build a project being integrated.  This is normal and expected.

Try the following remedy:

1. Fix the Make target by adding the missing step(s).

2. It is recommended that you run:

    ```bash
    make clean
    ```

    to reset back to a clean initial state, but you can also be more precise, and clean only certain folders.  For example, to clean only the src folder, run:

    ```bash
    make -Csrc clean
    ```

3. Run:

    ```bash
    make
    ```

### Missing File Warnings

The last step of the build generates the SD card image. If something went wrong earlier in the build process, or a snippet change for customization is incorrectd,
you will see warnings printed indicating that files that are expected to be integrated are missing.

These warnings should not happen the first time you build, with no customizations, so earlier troubleshooting steps may help with first time build errors.

If you see missing file warnings while in the midst of customizing, this would indicate that one of your snippets changes is incorrect, likely that the relative
path inside the project folder is incorrect.  Recheck your snippets changes and then try the remedy above to proceed.
