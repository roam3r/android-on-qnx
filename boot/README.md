# boot

## Overview

The boot folder contains files that are added to the boot partition.
Its Makefile downloads required firmware from their source repos on GitHub during the build.

## Content

The two types of boot files integrated in this folder are:

- configuration files
- firmware files

### configuration files

The following configuration files can be modified either before running a build or changed directly in the boot partition, after the image is built and flashed,
and will be checked during the next device boot:

- network
- wpa_supplicant.conf

#### network

This file is used to set certain network variables at boot time, if the file timestamp is newer than its corresponding setting file in the system partition.

The table below outlines the variables, what they control and provide an example of how to set them:

| Variable | Usage | Example |
| ---- | ---- | ---- |
| HOSTNAME | This variable is used to set the device host name. | HOSTNAME=qnxpi |
| IP_ADDR | This variable is used to set a static IP address.  If not present, the default value will obtain an IP address via DHCP. | IP_ADDR=192.168.0.220 |
| TIME_SERVERS | This variable is used to set one or more time servers, if present. | TIME_SERVERS=0.pool.ntp.org:1.pool.ntp.org |

#### wpa_supplicant.conf

Ths file is used to override Wi-Fi network details prior to first boot or on subsequent boots.

See the [Getting Started -> Wi-Fi](https://gitlab.com/qnx/quick-start-images/raspberry-pi-qnx-8.0-quick-start-image/-/wikis/Getting-started#wi-fi)
section of the wiki for the Quickstart Image for more details on how to populate the file.

Another means of setting the same network configuration can be achieved by altering a Wi-Fi snippets.
See the [snippets](../snippets#wifi-custom) README for more details.

### firmware files

The Raspberry PI firmware files are available to download from Github.  The Makefile in this folder automates the process to make this process as seamless as possible.

Device firmware files are downloaded in this folder and incorporated into the boot partition directly.

Wi-fi firmware is downloaded in the wifi subfolder, also from GitHub, but these files are integrated into the system partition.

Note that no customization is necessary at this time for firmware files that are integrated during the build.
