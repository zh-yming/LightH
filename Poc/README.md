# Proof Of Concept
The `outofbound.c` file in this folder demonstrates how to construct a 1-bit side channel using speculative stores in a loop (as described in our paper).  
Our experiments have been verified on both clang 16.0.0 and clang 14.0.4.

To run the experiment:
```
clang outofbound.c -o outofbound
python3 test.py
```
At this point, there is approximately an 80% chance of obtaining output consistent with the input.

To run with speculative load hardening:
```
clang -mllvm -x86-speculative-load-hardening -mllvm -x86-slh-lfence outofbound.c -o outofbound
python3 test.py
```
Here, branch prediction is mitigated using fences, reducing the probability of obtaining output consistent with the input to 50%, which is close to random guessing.