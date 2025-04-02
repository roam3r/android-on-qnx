#
# Copyright (c) 2025, BlackBerry Limited. All rights reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

ROOT_DIR := $(notdir $(CURDIR))
ifndef QCONFIG
QCONFIG=qconfig.mk
endif
include $(QCONFIG)

.PHONY: all clean wifi

all: start4.elf fixup4.dat bcm2711-rpi-4-b.dtb $(if $(wildcard wifi/*),wifi)

# download firmware required for SD card image from two different GitHub repos for RPI 4 BSP
start4.elf:
	wget https://github.com/raspberrypi/firmware/raw/refs/heads/master/boot/start4.elf

fixup4.dat:
	wget https://github.com/raspberrypi/firmware/raw/refs/heads/master/boot/fixup4.dat

bcm2711-rpi-4-b.dtb:
	wget https://github.com/raspberrypi/firmware/raw/refs/heads/master/boot/bcm2711-rpi-4-b.dtb

wifi:
	$(MAKE) -Cwifi

subdirs:=$(subst /Makefile,,$(wildcard */[Mm]akefile))

clean:
	$(foreach dir,$(subdirs), $(MAKE) -C$(dir) clean $(NEWLINE))
	$(RM_HOST) -rf start4.elf fixup4.dat bcm2711-rpi-4-b.dtb

-include $(BUILD_TEMPLATE)/template.mk
