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
unexport ROOT_DIR

.PHONY: all clean boot assets src

# Expands to a single newline character
define NEWLINE


endef

SUFFIXES := .mk

HOST_MKDIR := mkdir

PROJECT_DIR := $(shell pwd)
STAGE=$(PROJECT_DIR)
BOOT=$(STAGE)/boot
SYSTEM=$(STAGE)/system
ASSETS=$(STAGE)/assets
SRC=$(STAGE)/src
RPI4_BSP=$(PROJECT_DIR)/rpi4_bsp

all: rpi4.img

include qsc_packages.mk

subdirs:=$(subst /Makefile,,$(wildcard */[Mm]akefile))

clean:
	$(foreach dir,$(subdirs), $(MAKE) -C$(dir) clean $(NEWLINE))
	-$(MAKE) clean_qnx800
	-$(RM_HOST) -rf rpi4_bsp
	-$(RM_HOST) -rf build
	-$(RM_HOST) $(PWD)/output.txt
	-$(RM_HOST) -rf $(STAGE)/rpi4.img 

boot:
	$(MAKE) -Cboot

assets:
	$(MAKE) -Cassets

src:
	/bin/bash -c "set -a && source $(STAGE_QNX_SDP)/qnxsdp-env.sh && make -Csrc"

cacert.pem:
	mkdir -p system/etc/ssl/certs
	curl --show-error --fail --etag-save "$(PROJECT_DIR)/system/etc/ssl/certs/etag.txt" -o system/etc/ssl/certs/cacert.pem "https://curl.se/ca/cacert.pem"
	echo "Roots certificate download succeeded."

build_version:
	rm -rf $(PROJECT_DIR)/system/opt/screenwm/version.txt
	echo -n "`date -I`:" > $(PROJECT_DIR)/system/opt/screenwm/version.txt
	git log -1 --pretty=format:"%h" >> $(PROJECT_DIR)/system/opt/screenwm/version.txt
	if [ `git status --porcelain=1 --untracked-files=no | wc -l` -ne 0 ]; then echo -n '*' >> $(PROJECT_DIR)/system/opt/screenwm/version.txt; fi

rpi4.img: check_environment build_version $(PROJECT_DIR)/qnx800 update_mkqnximage cacert.pem rpi4_bsp boot $(if $(wildcard assets/*),assets) $(if $(wildcard src/*),src)
	echo "Building rpi4.img ..."
	$(RM_HOST) -rf $(STAGE)/rpi4.img 
	$(RM_HOST) -rf $(PROJECT_DIR)/build 
	$(HOST_MKDIR) -p $(PROJECT_DIR)/build 
	$(HOST_MKDIR) -p $(PROJECT_DIR)/build/local
	$(HOST_MKDIR) -p $(PROJECT_DIR)/build/local/snippets
	$(RM_HOST) -rf $(PROJECT_DIR)/build/output 
	cp -r $(PWD)/snippets/* $(PROJECT_DIR)/build/local/snippets 
	cd $(PROJECT_DIR)/build && \
	BOOT=$(BOOT) STAGE=$(STAGE) SYSTEM=$(SYSTEM) RPI4_BSP=$(RPI4_BSP) ASSETS=$(ASSETS) SRC=$(SRC) \
	/bin/bash -c "set -a && source $(STAGE_QNX_SDP)/qnxsdp-env.sh && $(PWD)/mkqstiimage.sh --config=$(PROJECT_DIR)/rpi4.config --copy=all --secure-procfs=no"
