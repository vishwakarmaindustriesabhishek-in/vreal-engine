/* SPDX-FileCopyright © 2025 Vishwakarma Industries
 *
 * SPDX-License-Identifier: GPL-2.0-or-later */

/** \file
 * \ingroup depsgraph
 */

#pragma once

struct Object;
struct Depsgraph;

namespace blender::deg::light_linking {

/* Set runtime light linking data on evaluated object. */
void eval_runtime_data(const ::Depsgraph *depsgraph, Object &object_eval);

}  // namespace blender::deg::light_linking
