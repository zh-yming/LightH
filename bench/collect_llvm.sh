#!/bin/bash

# Exit on any error
set -e

# Define LLVM version and installation directory
CUR_PATH=$(pwd)
INSTALL_DIR=$(pwd)/llvm-project-14.0.4.src/install

# Download LLVM source code
echo "Downloading LLVM 14.0.4..."
wget https://github.com/llvm/llvm-project/releases/download/llvmorg-14.0.4/llvm-project-14.0.4.src.tar.xz
# Extract the downloaded source code
echo "Extracting LLVM source code..."
tar -xf llvm-project-14.0.4.src.tar.xz
rm  llvm-project-14.0.4.src.tar.xz

# Create a build directory
echo "Creating build directory..."
mkdir -p llvm-project-14.0.4.src/build
cd llvm-project-14.0.4.src/build

# Configure the build with CMake
echo "Configuring the build with CMake..."
cmake -G "Unix Makefiles" -DCMAKE_INSTALL_PREFIX=$INSTALL_DIR -DCMAKE_BUILD_TYPE=RelWithDebInfo  -DLLVM_ENABLE_ASSERTIONS=On -DLLVM_ENABLE_PROJECTS='clang;lld' -DLLVM_TARGETS_TO_BUILD='X86' ../llvm

# Compile and install LLVM
echo "Compiling and installing LLVM..."
make $1
make install