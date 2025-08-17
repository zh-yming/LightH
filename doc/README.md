# LightHardening

To use LightHardening, you need to annotate:  
1. The entry points of functions to be analyzed.  
2. The security level of each function parameter.

For example, for an entry function like:
```c
test(int x[], int y)
```

You need to define a function like:
```c
int LightHardening_x[16];
int LightHardening_y;
void __attribute__((optnone)) LightHardeningEntry() {
    test(LightHardening_x, LightHardening_y);
}
```
This specifies that the entry point is `test`. The `__attribute__((optnone))` prevents the compiler from optimizing away this function call. Parameters passed to the function must be prefixed with `LightHardening_`.

For pointer parameters `p`, if the pointer's range is fixed (e.g., 16 as in the example above), it should be explicitly declared (e.g., `LightHardening_x[16]`). If the size is not fixed, you need to declare an additional variable named `annotation_variableLen_` + parameter name to indicate that the pointer length is variable, as shown below:
```c
int LightHardening_x[];
int annotation_variableLen_LightHardening_x;
```

The security level of parameters is annotated using `annotation_` + parameter name. Here:  
- `1` represents `HIGH`.  
- `2` represents `LOW`.  
- `3` represents `BOT` (indicating the parameter is uninitialized when passed).  

For example, in the above case, you can annotate as follows:
```c
int annotation_LightHardening_x[] = {HIGH};
int annotation_LightHardening_y[] = {LOW};
```

For struct variables, you need to annotate the security level of each field. For example:
```c
struct P {
    int x;
    int y;
};

struct P LightHardening_p;
int annotation_LightHardening_p[] = {
    HIGH, // Security level of field x is HIGH
    LOW   // Security level of field y is LOW
};
```

We have prepared two examples to demonstrate how to use LightHardening for protection:

## Example 1
In [example1](example1/example.c), `a` is an array of length 16, and `b` is an array of length 256. During speculative execution, accessing the `b` array may leak sensitive information (note that LightHardening treats all out-of-bounds accessed data as sensitive).  
```c
int test(int x, unsigned char a[], unsigned char b[]) {
    if (x < 16 && x > 0) {
        int y = a[x];
        int z = b[y];
        int w = b[z];
        return w;
    }
    return 0;
}
```

Using the following commands (If you are using LLVM version 16 or higher, you need to add the `-Xclang -no-opaque-pointers` option to preserve pointer type information):
```bash
clang -S -O2 -emit-llvm example.c -o example.ll
opt -load-pass-plugin=/your/path/to/lighthardning/build/libSpectrePass.so -passes=lightslh -S example.ll -o example_lightslh.ll
```
you can obtain the program protected by LightSLH. Replacing `lightslh` with `lightcut` or `lightfence` will generate the corresponding protected programs.  

In this example:  
- LightSLH adds a mask to the memory access of the `b[y]` array while leaving the `a[x]` and `b[z]` unchanged.  
- LightFence and LightCut add a fence to the branch.

## Example 2
The second example, [example2](example2/example.c), demonstrates protection against out-of-bounds memory access:
```c
int test(int in[], int out[], int len) {
    for (int i = 0; i < len; i++) {
        out[i] = in[i];
    }
    return 0;
}
```
- LightSLH adds a mask to the memory access `out[i]`.  
- LightFence adds a fence inside the loop.  
- LightCut adds a fence before the `return` statement outside the loop.