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

# versions of fonts to download
DEJAVU_VERSION=2.37
FONT_AWESOME_VERSION=6.7.2

.PHONY: all clean

all: setup_dirs dejavu-fonts-ttf-$(DEJAVU_VERSION) dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION) google_roboto fontawesome-free-$(FONT_AWESOME_VERSION)-desktop setup_confd

fontconfig_repo:
	git clone https://github.com/qnx-ports/fontconfig.git fontconfig_repo

google_fonts:
	wget https://github.com/google/fonts/archive/main.zip
	unzip main.zip
	mv fonts-main google_fonts
	$(RM_HOST) -rf main.zip

setup_dirs: fontconfig_repo
	mkdir -p fontconfig
	mkdir -p fontconfig/conf.avail
	mkdir -p fontconfig/conf.d
	mkdir -p ttf_otf
	cp -r fontconfig_repo/conf.d/* fontconfig/conf.avail
	rm fontconfig/conf.avail/05-reset-dirs-sample.conf
	sed -i '/<description/d; /its\:/d' fontconfig/conf.avail/*conf
	cp local.conf fontconfig
	$(RM_HOST) -rf fontconfig_repo

dejavu-fonts-ttf-$(DEJAVU_VERSION):
	wget http://sourceforge.net/projects/dejavu/files/dejavu/$(DEJAVU_VERSION)/dejavu-fonts-ttf-$(DEJAVU_VERSION).zip
	unzip -o dejavu-fonts-ttf-$(DEJAVU_VERSION).zip
	mv dejavu-fonts-ttf-$(DEJAVU_VERSION)/fontconfig/* fontconfig/conf.avail
	mv dejavu-fonts-ttf-$(DEJAVU_VERSION)/ttf/* ttf_otf

dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION):
	wget http://sourceforge.net/projects/dejavu/files/dejavu/$(DEJAVU_VERSION)/dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION).zip
	unzip -o dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION).zip
	mv dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION)/fontconfig/* fontconfig/conf.avail
	mv dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION)/ttf/* ttf_otf

google_roboto: google_fonts
	cp google_fonts/ofl/robotomono/RobotoMono-Italic[wght].ttf ttf_otf
	cp google_fonts/ofl/robotomono/RobotoMono[wght].ttf ttf_otf
	cp google_fonts/apache/robotoslab/RobotoSlab[wght].ttf ttf_otf
	cp google_fonts/axisregistry/tests/data/RobotoFlex[GRAD,XOPQ,XTRA,YOPQ,YTAS,YTDE,YTFI,YTLC,YTUC,opsz,slnt,wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/robotoserif/RobotoSerif-Italic[GRAD,opsz,wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/robotoserif/RobotoSerif[GRAD,opsz,wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/roboto/Roboto-Italic[wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/roboto/Roboto[wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/robotoflex/RobotoFlex[GRAD,XOPQ,XTRA,YOPQ,YTAS,YTDE,YTFI,YTLC,YTUC,opsz,slnt,wdth,wght].ttf ttf_otf
	cp google_fonts/ofl/robotocondensed/RobotoCondensed-Italic[wght].ttf ttf_otf
	cp google_fonts/ofl/robotocondensed/RobotoCondensed[wght].ttf ttf_otf

fontawesome-free-$(FONT_AWESOME_VERSION)-desktop:
	wget https://use.fontawesome.com/releases/v6.7.2/fontawesome-free-6.7.2-desktop.zip
	unzip fontawesome-free-$(FONT_AWESOME_VERSION)-desktop.zip
	cp fontawesome-free-$(FONT_AWESOME_VERSION)-desktop/otfs/* ttf_otf

setup_confd: dejavu-fonts-ttf-$(DEJAVU_VERSION) dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION) google_roboto
	$(foreach file,$(wildcard fontconfig/conf.avail/*), cd fontconfig/conf.d; $(LN_HOST) ../../$(file) $(notdir $(file));cd ../..;)
	cd ..

clean:
	$(RM_HOST) -rf dejavu-fonts-ttf-$(DEJAVU_VERSION)* dejavu-lgc-fonts-ttf-$(DEJAVU_VERSION)* fontawesome-free-$(FONT_AWESOME_VERSION)-desktop* fontconfig ttf_otf *_fonts fonts-main main.zip

-include $(BUILD_TEMPLATE)/template.mk
