#!/bin/bash
set -e
current_path=$(pwd)  # should be in wrapper directory
bench_workspace="$current_path/.."
workspace="$bench_workspace/.."

ClangPath="$bench_workspace/llvm-project-14.0.4.src/install/bin"
CC="$ClangPath/clang -S -emit-llvm -O2"
llvm_link="$ClangPath/llvm-link"
pq_path="$workspace/bench/crypto_code/PQClean/common"
mce_path="$workspace/bench/crypto_code/PQClean/crypto_kem/mceliece348864/clean"
OUTPUT_DIR="./llvm_ir_temp"
if [ -d "$OUTPUT_DIR" ]; then
    rm -r $OUTPUT_DIR
fi
mkdir -p $OUTPUT_DIR

cp $pq_path/aes.c $mce_path/aes.c
cp $pq_path/fips202.c $mce_path/sha2.c
cp $pq_path/randombytes.c $mce_path/randombytes.c

for file in $mce_path/*.c; do
    if [ -f "$file" ]; then
        base_name=$(basename "$file" .c)
        $CC "$file" -o "$OUTPUT_DIR/$base_name.ll" "-I$pq_path"
    fi
done


$llvm_link -S  $OUTPUT_DIR/*.ll -o $OUTPUT_DIR/mceliece.ll 
$llvm_link -S  $OUTPUT_DIR/mceliece.ll $current_path/PQClean/mceliece/mceliece_wrap.ll -o $current_path/PQClean/mceliece/mceliece_wrap.ll

