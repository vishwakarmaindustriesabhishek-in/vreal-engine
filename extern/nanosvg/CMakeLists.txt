# SPDX-FileCopyright © 2025 Vishwakarma Industries
#
# SPDX-License-Identifier: GPL-2.0-or-later

set(INC
  PUBLIC .
  ../../source/vreal/blenlib
)

set(SRC
  nanosvg.h
  nanosvgrast.h
  vreal_nanosvg.c
  vreal_raster.c
)

set(LIB
)

blender_add_lib(extern_nanosvg "${SRC}" "${INC}" "" "${LIB}")
add_library(bf::extern::nanosvg ALIAS extern_nanosvg)
