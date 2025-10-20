# vReal Engine

**A Free and Open Source 3D Creation Suite**

---

## Project Information

- **Name:** vReal Engine
- **Version:** Based on Blender (Derivative Work)
- **Company:** Vishwakarma Industries
- **Contact:** vishwakarmaindustries.abhishek@gmail.com
- **Copyright:** © 2025 Vishwakarma Industries
- **License:** GNU GPL v3.0 or later

---

## About vReal Engine

vReal Engine is a comprehensive 3D creation suite supporting the entire 3D pipeline:
- Modeling
- Rigging
- Animation
- Simulation
- Rendering
- Compositing
- Motion Tracking
- Video Editing

---

## Attribution

vReal Engine is based on **Blender**, the renowned open-source 3D creation software.

**Original Blender Project:**
- Website: https://www.blender.org
- Documentation: https://docs.blender.org/manual/en/latest/
- Copyright: Blender Foundation and Blender Authors
- License: GPL-3.0-or-later

---

## Directory Structure

```
vReal Engine/
├── source/vreal/          # Main source code (formerly source/blender)
├── scripts/               # Python scripts and add-ons
├── release/               # Platform-specific release files
├── doc/                   # Documentation
├── tests/                 # Test suites
├── tools/                 # Development tools
├── extern/                # External libraries
└── build_files/           # Build system configuration
```

---

## Key Changes from Blender

### Rebranding
- All "Blender" references replaced with "vReal Engine"
- Copyright updated to Vishwakarma Industries (2025)
- Contact information updated
- Main source directory: `source/blender` → `source/vreal`

### Files Renamed
- **100+ source files** renamed from blender_* to vreal_*
- **5+ directories** renamed
- **All build configuration** files updated
- **Platform-specific** files for Windows, macOS, Linux updated

---

## Building vReal Engine

### Prerequisites
- CMake 3.10 or later
- C/C++ compiler (GCC, Clang, MSVC)
- Python 3.x
- Platform-specific dependencies

### Build Steps

```bash
# Clean any previous builds
rm -rf build/

# Configure
cmake -S . -B build

# Build
cmake --build build -j$(nproc)

# The executable will be at:
./build/bin/vreal
```

---

## License

vReal Engine is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 3 of the License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

You should have received a copy of the GNU General Public License along with this program. If not, see <https://www.gnu.org/licenses/>.

---

## Contact & Support

**Vishwakarma Industries**

- **Email:** vishwakarmaindustries.abhishek@gmail.com
- **Copyright:** © 2025 Vishwakarma Industries

For information about the original Blender project, please visit https://www.blender.org

---

## Legal Notice

This is a derivative work based on Blender. All original Blender code and contributions remain under their original copyright and licensing terms. The GPL license allows for derivative works under the same license terms. vReal Engine maintains full compliance with GPL requirements including:

- Source code availability
- License preservation
- Original copyright attribution
- Same licensing terms for derivative work

---

*vReal Engine - Empowering 3D Creation*

*Based on Blender - The Free and Open Source 3D Creation Suite*
