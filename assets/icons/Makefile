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

MATERIAL_DESIGN_ICONS_VERSION=4.0.0

all: round_power_button round_add_circle_button gears_icon cube_icon maze_icon video_icon

# Download latest Material Icon's release zip file
$(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION):
	mkdir -p $(PWD)/icons/google
	wget https://github.com/google/material-design-icons/archive/refs/tags/$(MATERIAL_DESIGN_ICONS_VERSION).zip
	unzip $(MATERIAL_DESIGN_ICONS_VERSION).zip
	$(RM_HOST) -rf $(MATERIAL_DESIGN_ICONS_VERSION).zip

# Example targets downloading some Google icons for desktop customization
# black icons are downloaded first, and then colorized to white icons with ImageMagick's convert utility
round_power_button: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/action/power_settings_new/materialiconsround/black/res/drawable-xxxhdpi/round_power_settings_new_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/round_power_button_black.bmp
	convert icons/google/round_power_button_black.bmp PNG32:icons/google/round_power_button_black.png
	convert icons/google/round_power_button_black.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/round_power_button_white.png
	rm icons/google/round_power_button_black.bmp

round_add_circle_button: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/content/add_circle_outline/materialiconsround/black/res/drawable-xxxhdpi/round_add_circle_outline_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/round_add_circle_button_black.bmp
	convert icons/google/round_add_circle_button_black.bmp PNG32:icons/google/round_add_circle_button_black.png
	convert icons/google/round_add_circle_button_black.bmp +level-colors "#ffffff", icons/google/round_add_circle_button_white.bmp
	convert icons/google/round_add_circle_button_white.bmp PNG32:icons/google/round_add_circle_button_white.png
	convert icons/google/round_add_circle_button_black.bmp -alpha set -background none -channel A -evaluate multiply 0.25 +channel PNG32:icons/google/round_add_circle_button_black_translucent.png
	convert icons/google/round_add_circle_button_white.bmp -alpha set -background none -channel A -evaluate multiply 0.25 +channel PNG32:icons/google/round_add_circle_button_white_translucent.png
	rm icons/google/round_add_circle_button_*.bmp

gears_icon: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/action/settings/materialicons/black/res/drawable-xxxhdpi/baseline_settings_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/gears_icon_black_large.bmp
	convert icons/google/gears_icon_black_large.bmp PNG32:icons/google/gears_icon_black_large.png
	convert icons/google/gears_icon_black_large.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/gears_icon_white_large.png
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/action/settings/materialicons/black/res/drawable-xxxhdpi/baseline_settings_black_36.png -resize 40x40 -type TrueColorAlpha icons/google/gears_icon_black.bmp
	convert icons/google/gears_icon_black.bmp PNG32:icons/google/gears_icon_black.png
	convert icons/google/gears_icon_black.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/gears_icon_white.png
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/action/settings/materialicons/black/res/drawable-xxxhdpi/baseline_settings_black_36.png -resize 40x40 -type TrueColorAlpha icons/google/gears_icon_black.bmp
	rm icons/google/gears_icon_black*.bmp

cube_icon: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/image/crop_square/materialicons/black/res/drawable-xxxhdpi/baseline_crop_square_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/cube_icon_black_large.bmp
	convert icons/google/cube_icon_black_large.bmp PNG32:icons/google/cube_icon_black_large.png
	convert icons/google/cube_icon_black_large.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/cube_icon_white_large.png
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/image/crop_square/materialicons/black/res/drawable-xxxhdpi/baseline_crop_square_black_36.png -resize 40x40 -type TrueColorAlpha icons/google/cube_icon_black.bmp
	convert icons/google/cube_icon_black.bmp PNG32:icons/google/cube_icon_black.png
	convert icons/google/cube_icon_black.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/cube_icon_white.png
	rm icons/google/cube_icon_black*.bmp

maze_icon: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/navigation/subdirectory_arrow_left/materialiconssharp/black/res/drawable-xxxhdpi/sharp_subdirectory_arrow_left_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/maze_icon_black_large.bmp
	convert icons/google/maze_icon_black_large.bmp PNG32:icons/google/maze_icon_black_large.png
	convert icons/google/maze_icon_black_large.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/maze_icon_white_large.png
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/navigation/subdirectory_arrow_left/materialiconssharp/black/res/drawable-xxxhdpi/sharp_subdirectory_arrow_left_black_36.png -resize 40x40 -type TrueColorAlpha icons/google/maze_icon_black.bmp
	convert icons/google/maze_icon_black.bmp PNG32:icons/google/maze_icon_black.png
	convert icons/google/maze_icon_black.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/maze_icon_white.png
	rm icons/google/maze_icon_black*.bmp

video_icon: $(PWD)/material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/av/videocam/materialicons/black/res/drawable-xxxhdpi/baseline_videocam_black_36.png -resize 128x128 -type TrueColorAlpha icons/google/video_icon_black_large.bmp
	convert icons/google/video_icon_black_large.bmp PNG32:icons/google/video_icon_black_large.png
	convert icons/google/video_icon_black_large.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/video_icon_white_large.png
	convert material-design-icons-$(MATERIAL_DESIGN_ICONS_VERSION)/android/av/videocam/materialicons/black/res/drawable-xxxhdpi/baseline_videocam_black_36.png -resize 40x40 -type TrueColorAlpha icons/google/video_icon_black.bmp
	convert icons/google/video_icon_black.bmp PNG32:icons/google/video_icon_black.png
	convert icons/google/video_icon_black.bmp -type TrueColorAlpha +level-colors "#ffffff", PNG32:icons/google/video_icon_white.png
	rm icons/google/video_icon_black*.bmp

clean:
	$(RM_HOST) -rf *$(MATERIAL_DESIGN_ICONS_VERSION)*
	$(RM_HOST) -rf $(PWD)/icons

-include $(BUILD_TEMPLATE)/template.mk
