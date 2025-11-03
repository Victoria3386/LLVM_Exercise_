# SimpleLICM: Loop-Invariant Code Motion Pass

This LLVM pass identifies and hoists loop-invariant instructions to the loop preheader using a worklist-based algorithm. It was implemented for the Advanced Compiler homework to demonstrate safe and effective loop optimization.

## Build Instructions

From the `build-llvm17` directory:

```bash
make
```

This builds all passes, including `SimpleLICM.so`.

## Run Instructions

To run the pass on `matmul_canonical.ll` and output to `matmul_licm.ll`:

```bash
opt-17 -load-pass-plugin ./lib/libSimpleLICM.so -passes=simple-licm -S \
  -o ../lib/matmul_licm.ll ../lib/matmul_canonical.ll
```

The pass prints `Checking:` logs for each instruction and `Hoisting:` logs for those moved to the preheader. Modified IR is written to `matmul_licm.ll`.

## Pass Behavior

The pass hoists instructions that:
- Are not PHI nodes
- Do not read or write memory
- Are safe to speculatively execute
- Dominate all loop exits

It uses `isSafeToSpeculativelyExecute()` and `DominatorTree` to ensure correctness.

## Test Case

The pass was tested on a modified `matmul.c` that includes a loop-invariant scalar multiply. LLVM lowers this to `fmuladd`, which is skipped due to memory reads — confirming the pass behaves safely and conservatively.

To force hoisting for demonstration, use a pure expression like:

```c
double bias = 2.0 * 3.0;
C[i][j] = bias + A[i][j] + B[i][j];
```

This generates a pure `fmul` or `fadd` with constants, which will be hoisted.

## Optional: LoopInfoExample

To run the loop structure analysis pass:

```bash
opt-17 -load-pass-plugin ./lib/libLoopInfoExample.so -passes=loop-info-example -S \
  ../lib/matmul_canonical.ll
```

This prints loop depth, preheader, latch, and nested loop structure.

## Directory Structure

```
llvm-tutor/
├── lib/
│   ├── SimpleLICM.cpp          # Your pass implementation
│   ├── matmul.c                # Test case source
│   ├── matmul_canonical.ll     # LLVM IR input
│   ├── matmul_licm.ll          # Output after LICM
├── build-llvm17/
│   ├── lib/libSimpleLICM.so    # Compiled pass
├── README-SimpleLICM.md        # This file
```

## Known Limitations

- The pass does not hoist memory-reading instructions (e.g., `load`, `fmuladd`) for safety.
- Instructions must dominate all loop exits to be hoisted.
- The pass does not handle nested loops differently — it treats each loop independently.

## Instructor Notes

To verify hoisting, use `matmul.c` with a pure expression like:

```c
double bias = 2.0 * 3.0;
C[i][j] = bias + A[i][j] + B[i][j];
```

This will generate a hoistable `fmul` instruction. Run the pass and look for `Hoisting:` logs in the terminal and hoisted instructions in the `.preheader:` block of `matmul_licm.ll`.

## Author

Victoria V. Gonzalez  
Date: 11/1/25  
Advanced Compiler LLVM Exercise – Fall 2025  
Tested on LLVM 17 with WSL and Visual Studio Code