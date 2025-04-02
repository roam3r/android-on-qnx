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

SHELL := /bin/bash

INSTALL_PACKAGES_LIST = ${PWD}/qsc_install_packages.list

STAGE_QNX_SDP=$(PROJECT_DIR)/qnx800

check_environment:
ifeq ("${QSC_CLT_PATH}","")
	echo "QSC_CLT_PATH is not defined.  Exiting."
	exit 1
else
	echo "Proceeding to install QNX SDP and build the image."
endif

update_mkqnximage: $(STAGE_QNX_SDP)
	cp -r $(PROJECT_DIR)/mkqnximage $(STAGE_QNX_SDP)/host/common

rpi4_bsp: $(STAGE_QNX_SDP)
	-$(RM_HOST) -rf rpi4_bsp
	unzip -d rpi4_bsp $(shell ls $(STAGE_QNX_SDP)/bsp/BSP_raspberrypi-bcm2711-rpi4_* | tail -1)
	cd rpi4_bsp && $(MAKE) clean
	cd rpi4_bsp/src/hardware/ && patch -p1 --binary < $(PROJECT_DIR)/src/patches/i2c.patch
	cd rpi4_bsp && $(MAKE) prebuilt
	cd rpi4_bsp/src && $(MAKE) hinstall install
	rm -f rpi4_bsp/prebuilt/aarch64le/sbin/i2c-bcm2711 && \
		cp rpi4_bsp/install/aarch64le/sbin/i2c-bcm2711 rpi4_bsp/prebuilt/aarch64le/sbin/i2c-bcm2711
	/bin/bash -c "set -a && source $(STAGE_QNX_SDP)/qnxsdp-env.sh && make -C$(PWD)/rpi4_bsp all install"

$(STAGE_QNX_SDP): $(INSTALL_PACKAGES_LIST) options_file
	$(QSC_CLT_PATH) -mirrorBaseline qnx800 @options_file
	$(QSC_CLT_PATH) -setExperimentalEnabled=true -setPolicy=conservative -destination $(STAGE_QNX_SDP) -importAndInstall $(INSTALL_PACKAGES_LIST) @options_file

clean_qnx800:
	$(QSC_CLT_PATH) -uninstallBaseline $(STAGE_QNX_SDP)
