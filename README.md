# LightHardeing

This repository contains the code required for the paper *Place Protections at the Right Place: Targeted Hardening for Cryptographic Code against Spectre v1*.

LightHardening has been tested only on Ubuntu22.04 systems.

## Dependencies:
- gcc & g++ (>=12)
- CMake
- LLVM
- Python 3

The results presented in the paper can be reproduced by following the setup described in [Bench](bench/README.md). 

The side-channel attacks discussed in Section 7.2 of the paper can be reproduced by following the setup described in [Poc](Poc/README.md).

## Build
```
mkdir build && cd build
cmake ..
make -j$(nproc)
```
After building, you will find a shared library named `libSpectrePass.so` in the `build` folder. This library includes the LLVM passes we implemented: `lightslh`, `lightfence`, and `lightcut`.

## Use LightHardening
Refer to the instructions in [doc](doc/README.md) for annotating the entry functions and their corresponding parameters. After compiling the code with LLVM to generate an LLVM IR file (e.g., `example.ll`), you can apply the LightSLH defense using the following command:

```
opt -S -load-pass-plugin=/your/path/toLightHardening/build/libSpectrePass.so -passes=lightslh example.ll -o example.ll
```

This will produce an LLVM IR file with the LightSLH defense applied.

