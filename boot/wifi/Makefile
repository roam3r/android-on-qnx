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

.PHONY: all clean

all: cyfmac43455-sdio.bin cyfmac43455-sdio.clm_blob brcmfmac43455-sdio.raspberrypi,4-model-b.txt

# download firmware required for SD card image from two different GitHub repos for RPI 4 BSP
cyfmac43455-sdio.bin:
	wget https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/cypress/cyfmac43455-sdio.bin

cyfmac43455-sdio.clm_blob:
	wget https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/cypress/cyfmac43455-sdio.clm_blob

brcmfmac43455-sdio.raspberrypi,4-model-b.txt:
	wget https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/plain/brcm/brcmfmac43455-sdio.raspberrypi,4-model-b.txt

clean:
	$(RM_HOST) cyfmac43455-sdio.bin cyfmac43455-sdio.clm_blob brcmfmac43455-sdio.raspberrypi,4-model-b.txt

-include $(BUILD_TEMPLATE)/template.mk
