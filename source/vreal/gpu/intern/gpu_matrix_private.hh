/* SPDX-FileCopyright © 2025 Vishwakarma Industries
 *
 * SPDX-License-Identifier: GPL-2.0-or-later */

/** \file
 * \ingroup gpu
 */

#pragma once

struct GPUMatrixState;

GPUMatrixState *GPU_matrix_state_create();
void GPU_matrix_state_discard(GPUMatrixState *state);
