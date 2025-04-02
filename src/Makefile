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

QCONF_OVERRIDE=$(PWD)/qconf-override.mk

.PHONY: all clean

all: bash vim cairo rpi-gpio rpi-mailbox rpi-thermal simple-terminal screenwm SDL SDL_image SDL_ttf SDL_net pattern-race

build-files:
	git clone https://github.com/qnx-ports/build-files.git -b freedesktop-workaround
	git clone https://github.com/mesonbuild/meson.git -b 1.7.0
	mkdir -p $(PWD)/stage
	mkdir -p $(PWD)/stage/nto
	mkdir -p $(PWD)/stage/nto/usr/include
	mkdir -p $(PWD)/stage/nto/aarch64le/usr/lib

bash: build-files
	$(RM_HOST) -rf bash
	git clone https://github.com/qnx-ports/bash.git
	touch build-files/ports/bash/nto-x86_64-o/Makefile.dnm
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	QNX_PROJECT_ROOT="$(PWD)/bash" make -C build-files/ports/bash install -j4

vim: build-files
	$(RM_HOST) -rf vim
	git clone https://github.com/vim/vim.git -b v9.1.1198
	touch build-files/ports/vim/nto-x86_64-o/Makefile.dnm
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	QNX_PROJECT_ROOT="$(PWD)/vim" make -C build-files/ports/vim install JLEVEL=4

cairo: build-files
	$(RM_HOST) -rf cairo
	git clone https://github.com/qnx-ports/cairo.git
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	QNX_ARCH=aarch64le \
	/bin/bash build-files/ports/cairo/install_all.sh
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	QNX_ARCH=aarch64le \
	QNX_PROJECT_ROOT="$(PWD)/cairo" JLEVEL=4 make -C build-files/ports/cairo install
	rm -f $(PWD)/stage/nto/usr/include/cairo 
	ln -s  $(PWD)/stage/nto/aarch64le/usr/local/include/cairo $(PWD)/stage/nto/usr/include/cairo 
	cp -rp  $(PWD)/stage/nto/aarch64le/usr/local/lib/lib* $(PWD)/stage/nto/aarch64le/usr/lib 

rpi-gpio: cairo
	$(RM_HOST) -rf rpi-gpio
	git clone https://gitlab.com/qnx/projects/rpi-gpio
	cd rpi-gpio && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	make hinstall
	cd rpi-gpio && \
	MY_STAGE=$(PWD)/stage make
	cd rpi-gpio && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	MY_STAGE=$(PWD)/stage make install

simple-terminal: cairo
	$(RM_HOST) -rf simple-terminal
	git clone https://gitlab.com/qnx/sample-apps/simple-terminal.git
	touch simple-terminal/qnx/build/nto/x86_64/o/Makefile.dnm
	cd simple-terminal && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	MY_STAGE=$(PWD)/stage make -C qnx/build install

screenwm: cairo
	$(RM_HOST) -rf screenwm
	git clone https://gitlab.com/elahav/screenwm.git
	touch screenwm/x86_64/Makefile.dnm
	touch screenwm/themes/photon/x86_64/Makefile.dnm
	cp -r screenwm/aarch64/le screenwm/themes/photon/aarch64/so.le
	cd screenwm && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	MY_STAGE=$(PWD)/stage make hinstall install

rpi-thermal: rpi-mailbox
	$(RM_HOST) -rf rpi-thermal
	git clone https://gitlab.com/qnx/projects/rpi-thermal.git
	cd rpi-thermal && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	MY_STAGE=$(PWD)/stage make
	cp rpi-thermal/aarch64/le/rpi_thermal $(PWD)/stage/nto/aarch64le/sbin/rpi_thermal

rpi-mailbox:
	$(RM_HOST) -rf rpi-mailbox
	git clone https://gitlab.com/qnx/projects/rpi-mailbox.git
	cd rpi-mailbox && \
	QCONF_OVERRIDE=$(PWD)/qconf-override.mk \
	MY_STAGE=$(PWD)/stage make
	cp rpi-mailbox/aarch64/le/rpi_mbox $(PWD)/stage/nto/aarch64le/sbin/rpi_mbox
	cp -r rpi-mailbox/public/* $(PWD)/stage/nto/usr/include

SDL:
	$(RM_HOST) -rf SDL
	mkdir -p $(PWD)/stage/nto/lib
	git clone https://github.com/libsdl-org/SDL.git -b SDL2
	cd SDL && git apply $(PWD)/patches/SDL.patch
	mkdir SDL/build
	cd SDL/build && cmake .. -DCMAKE_TOOLCHAIN_FILE=$(PWD)/patches/aarch64-qnx.cmake -DSDL_X11=0 -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=$(PWD)/stage/nto
	cd SDL/build && make install

SDL_image: SDL
	$(RM_HOST) -rf SDL_image
	git clone https://github.com/libsdl-org/SDL_image.git -b SDL2
	mkdir SDL_image/build
	cd SDL_image/build && cmake .. -DCMAKE_TOOLCHAIN_FILE=$(PWD)/patches/aarch64-qnx.cmake -DCMAKE_BUILD_TYPE=Release \
	 -DCMAKE_INSTALL_PREFIX=$(PWD)/stage/nto \
	 -DSDL2_LIBRARY=$(PWD)/stage/nto/lib/libSDL2-2.0.so -DSDL2_INCLUDE_DIR=$(PWD)/stage/nto/include/SDL2 
	cd SDL_image/build && make
	cd SDL_image/build && make install
	cp SDL_image/build/show* $(PWD)/stage/nto/bin

SDL_net: SDL
	$(RM_HOST) -rf SDL_net
	git clone https://github.com/libsdl-org/SDL_net.git -b SDL2
	cd SDL_net && git apply $(PWD)/patches/SDL_net.patch
	mkdir SDL_net/build
	cd SDL_net/build && cmake .. -DCMAKE_TOOLCHAIN_FILE=$(PWD)/patches/aarch64-qnx.cmake -DCMAKE_BUILD_TYPE=Release \
	 -DCMAKE_INSTALL_PREFIX=$(PWD)/stage/nto \
	 -DSDL2_LIBRARY=$(PWD)/stage/nto/lib/libSDL2-2.0.so -DSDL2_INCLUDE_DIR=$(PWD)/stage/nto/include/SDL2
	cd SDL_net/build && make
	cd SDL_net/build && make install

SDL_ttf: SDL
	$(RM_HOST) -rf SDL_ttf
	git clone https://github.com/libsdl-org/SDL_ttf.git -b SDL2
	mkdir SDL_ttf/build
	cd SDL_ttf/build && \
	 cmake .. -DCMAKE_TOOLCHAIN_FILE=$(PWD)/patches/aarch64-qnx.cmake -DCMAKE_BUILD_TYPE=Release \
	 -DCMAKE_INSTALL_PREFIX=$(PWD)/stage/nto \
	 -DSDL2_LIBRARY=$(PWD)/stage/nto/lib/libSDL2-2.0.so -DSDL2_INCLUDE_DIR=$(PWD)/stage/nto/include/SDL2 
	cd SDL_ttf/build && make
	cd SDL_ttf/build && make install
	cp SDL_ttf/build/showfont $(PWD)/stage/nto/bin

pattern-race:
	$(RM_HOST) -rf pattern-race
	git clone https://gitlab.com/ad2lahav/pattern-race
	mkdir pattern-race/build
	cd pattern-race/build && \
	 cmake .. -DCMAKE_TOOLCHAIN_FILE=$(PWD)/patches/aarch64-qnx.cmake -DCMAKE_BUILD_TYPE=Release \
	 -DCMAKE_INSTALL_PREFIX=$(PWD)/stage/nto \
	 -DSDL2_DIR=$(PWD)/stage/nto/lib/cmake/SDL2 
	cd pattern-race/build && make
	mkdir -p $(PWD)/stage/nto/share/patrace
	cp pattern-race/build/patrace $(PWD)/stage/nto/share/patrace
	cp -r pattern-race/assets $(PWD)/stage/nto/share/patrace

subdirs:=$(subst /Makefile,,$(wildcard */[Mm]akefile)) $(subst /CMakeLists.txt,,$(wildcard */CMakeLists.txt))

clean:
	$(foreach dir,$(subdirs), $(RM_HOST) -rf $(dir);$(NEWLINE))
	$(RM_HOST) -rf bash glib libffi pcre2 zlib libexpat libiconv* fontconfig pixman cairo vim rpi-gpio rpi-thermal rpi-mailbox simple-terminal screenwm build-files meson
	$(RM_HOST) -rf stage
-include $(BUILD_TEMPLATE)/template.mk
