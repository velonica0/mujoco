# Copyright 2026 DeepMind Technologies Limited
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Toolchain file for cross-compiling to riscv64 Linux with the RISC-V Vector extension, using Clang
# and the Debian/Ubuntu riscv64 cross libraries. Tests run under QEMU user-mode emulation; set
# QEMU_CPU to select the emulated vector length.
#
# GCC 14 to 16 are unsuitable until https://gcc.gnu.org/PR126932 is fixed in a release: they emit
# vector FMAs despite -ffp-contract=off, which breaks the bit-exact SIMD parity tests.

set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR riscv64)

set(CMAKE_C_COMPILER clang-18)
set(CMAKE_CXX_COMPILER clang++-18)
set(CMAKE_C_COMPILER_TARGET riscv64-linux-gnu)
set(CMAKE_CXX_COMPILER_TARGET riscv64-linux-gnu)
set(CMAKE_C_FLAGS_INIT "-march=rv64gcv")
set(CMAKE_CXX_FLAGS_INIT "-march=rv64gcv")

# compiler-rt provides __muloti4, which libgcc lacks.
set(CMAKE_EXE_LINKER_FLAGS_INIT "-rtlib=compiler-rt -unwindlib=libgcc")
set(CMAKE_SHARED_LINKER_FLAGS_INIT "-rtlib=compiler-rt -unwindlib=libgcc")

set(CMAKE_FIND_ROOT_PATH /usr/riscv64-linux-gnu)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE ONLY)

set(CMAKE_CROSSCOMPILING_EMULATOR qemu-riscv64-static -L /usr/riscv64-linux-gnu)
