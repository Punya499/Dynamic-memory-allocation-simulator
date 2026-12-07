# Dynamic Memory Allocation Simulator

**Capstone Project — Operating Systems (ENCS351)**  
**Department of Computer Science and Engineering**  
**School of Engineering and Technology, K.R. Mangalam University**

- **Submitted By:** Punya Prasun
- **Course:** Operating Systems (ENCS351)

---

## Overview

This repository implements a contiguous **Dynamic Memory Allocation Simulator** in C (`C11`) using a **doubly-linked list** to manage physical memory partitions and free holes. It demonstrates core Operating System memory management concepts including **First Fit (`F`)**, **Best Fit (`B`)**, and **Worst Fit (`W`)** placement policies, **automatic adjacent hole coalescing**, **memory compaction**, and **internal/external fragmentation analytics**.

## Key Features

- **Contiguous Allocation Algorithms:**
  - **First Fit (`F`):** Scans from address `0` and allocates the first free hole large enough for the request.
  - **Best Fit (`B`):** Evaluates all free holes and selects the smallest hole capable of holding the process, minimizing leftover space.
  - **Worst Fit (`W`):** Evaluates all free holes and selects the largest available hole, leaving larger residual fragments.
- **Automatic Hole Coalescing (`RL`):** Immediately merges newly freed blocks with adjacent left and/or right free holes in $O(1)$ pointer time.
- **Memory Compaction (`C`):** Relocates all active processes contiguously starting at address `0` and consolidates scattered holes into a single free block at high memory.
- **Fragmentation & Utilization Metrics (`STAT`):** Computes allocated memory, remaining free memory, hole count, internal fragmentation (`0` bytes under dynamic partitioning), and external fragmentation ($1 - \frac{\text{Largest Free Hole}}{\text{Total Free Memory}}$).
- **Dual Execution Modes:** Supports both an interactive shell (`allocator>`) and batch execution from test script files.

## Repository Structure

```text
ENCS351-Dynamic-Memory-Allocation-Simulator/
├── src/
│   └── memory_allocator.c        # Core doubly-linked list allocator & CLI engine
├── tests/
│   ├── sample_workload.txt       # Normal, boundary & invalid input test suite
│   └── benchmark_partitions.txt  # Multi-hole benchmark (100, 500, 200, 300, 600)
├── Makefile                      # GCC build and test automation
├── .gitignore
└── README.md
```

## Build & Usage

### 1. Compile the Simulator
```bash
make
```

### 2. Interactive Mode
```bash
./allocator 1048576
```
Supported interactive commands:
- `RQ <PID> <SIZE> <F|B|W>` — Request `<SIZE>` bytes for `<PID>` using First (`F`), Best (`B`), or Worst (`W`) Fit.
- `RL <PID>` — Release memory allocated to `<PID>` and merge adjacent free holes.
- `C` — Compact all active processes to address `0` and merge all free holes.
- `STAT` — Print the complete address map (`[start : end]`) and fragmentation metrics.
- `HELP` — Display command syntax help.
- `X` — Exit cleanly and release simulator heap memory.

### 3. Scripted / Batch Mode
```bash
./allocator 1048576 tests/sample_workload.txt
```

## Example Output

```text
==================== MEMORY STATUS MAP ====================
Addresses [      0 :  199999]  Process P1         (200000 bytes)
Addresses [ 200000 :  549999]  Unused (Free Hole: 350000 bytes)
Addresses [ 550000 :  699999]  Process P3         (150000 bytes)
Addresses [ 700000 : 1048575]  Unused (Free Hole: 348576 bytes)
------------------------------------------------------------
MEMORY & FRAGMENTATION METRICS
  Total Physical Memory     : 1048576 bytes
  Allocated Memory          : 350000 bytes (33.38% utilization)
  Remaining Free Memory     : 698576 bytes across 2 hole(s)
  Largest Contiguous Hole   : 350000 bytes
  Internal Fragmentation    : 0 bytes (Dynamic partitioning)
  External Fragmentation    : 49.90% (1 - LargestHole/TotalFree)
  Active Processes          : 2
  Allocation Requests       : 3 total (3 succeeded, 0 failed)
------------------------------------------------------------
```
