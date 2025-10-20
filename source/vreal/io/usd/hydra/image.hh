/* SPDX-FileCopyright © 2025 Vishwakarma Industries
 *
 * SPDX-License-Identifier: GPL-2.0-or-later */

#pragma once

#include <string>

struct Main;
struct Scene;
struct Image;
struct ImageUser;

namespace blender::io::hydra {

std::string cache_or_get_image_file(Main *bmain, Scene *Scene, Image *image, ImageUser *iuser);

}  // namespace blender::io::hydra
