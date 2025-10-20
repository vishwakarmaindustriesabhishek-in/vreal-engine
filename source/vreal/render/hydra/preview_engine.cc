/* SPDX-FileCopyright © 2025 Vishwakarma Industries
 *
 * SPDX-License-Identifier: GPL-2.0-or-later */

#include "preview_engine.hh"

namespace blender::render::hydra {

void PreviewEngine::notify_status(float /*progress*/,
                                  const std::string & /*title*/,
                                  const std::string & /*info*/)
{
  /* Empty function. */
}

}  // namespace blender::render::hydra
