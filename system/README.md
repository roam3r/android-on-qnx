# system

## Overview

The system folder can be used for files that are directly added to the system partition, separately from binaries and configuration files that are part of QNX Software Center packages, or open source projects that are downloaded and built.  

Aside from a couple of exceptions, the relative path in the folder is usually consistent with the relative file intended for the file to be placed in the system partition, but this mapping is controlled by the snippet that includes each file.

## Content

The three types of system files integrated in this folder are:

- customized system configuration files
- image files

Note, root certificates for SSL downloads are downloaded and stored in this folder for inclusion at build time.

### Customized System Configuration Files

The Quickstart BSP, like the Quickstart image, has a unique configuration that is closer to what Raspberry PI 4 users are accustomed to, rather than a configuration that would be more locked down on a production device running QNX.

The following table points out where certain configuration files are located in the folder:

| Configuration File Category | Relative Path |
| ---- | ---- |
| SPI configuration | etc/config/spi |
| DHCP configuration | etc/dhcpd |
| SSH daemon configuration | etc/ssh |
| camera / touchscreen configuration | etc/system/config |
| USB launcher configuration | /etc/usblauncher |
| network configuration | etc |
| GPIO sample Python code | etc/gpio |

Some of the customizations will be explored in more detail in the [snippets](../snippets) README.  However, users of this project can further tailor the configuration to their preferences.

#### Image Files

The folder, [opt/screenwm/images](opt/screenwm/images), contains image files for desktop backgrounds and icons, that could apply to either the screenwm window manager dock, or the demolauncher application that launches by default.

See the [snippets](../snippets) README for more details on how to customize the desktop to suit your preferences.
