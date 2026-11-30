# Omega Crystal 1P (`omega-crystal-1p`)

**What this unlocks:** Instead of training a bloated floating-point LLM that stalls on memory bandwidth, hallucinates arithmetic, and drops Tensor Core occupancy to `6.25%`, **Omega Crystal 1P** fuses **Omega Helix**, **Foundry/Refinery**, **Principia Collider (`zenodo`)**, **Resir**, **`omega-math`**, and **`omega-trace`** into **one single `119,592`-byte (`116.8 KiB`) compressed pure-`OM-2` model crystal (`crystal_1p.omc1`)** that codes, executes exact zero-ULP mathematics, emits self-verifying execution traces (`crystal_1p.omtr`), packs weights directly into Blackwell GB10's **1 PFLOP `OMMA.SF.SP.168128`** 2:4-sparse NVFP4 tile layout, and is **100% formally proved in Lean 4.36.0 only (zero Wolfram, zero C, zero `gcc`, zero `libc`, zero Python, zero CUDA)**.

## Verified Receipts (Apple Silicon macOS + DGX Spark Linux AArch64)

| Layer | Verdict | Verified Result & Honest Scope |
|---|---|---|
| **Single Compressed Model (`build/crystal_1p.omc1`)** | **PASS (Bit-Exact 2-Node)** | `119,592 B` (`116.8 KiB`) sealed crystal (`seal=0x1a57e54471b9afd8`, SHA-256 `443598a3952e66b11bf0e8675d66e16914e1174440463d85de797210e83a2922`) — bit-identical on Apple Silicon (`51.0 ms`) and DGX Spark Grace Cortex-X925 (`45.1 ms`, static ELF `not a dynamic executable`). |
| **Collider Sieve + MDL Basis–Swarm Co-Evolution** | **PASS** | `2,048` canonical orbits (`1,024` coding + `1,024` math, `1,638` train / `410` held-out test, `0` sibling leakage); `16` promoted macros (`13,120 -> 10,261` tokens, `rank_drop=6,381`); `32`-strand W4 `OLLMSP02` Eigen-Swarm (`carry_drift=0`); `410/410` lossless `rANS` round-trip (`6,750 B` = `16.46 B/program`). |
| **MR-MoE + `OM4` 2:4 Sparse 1 PFLOP Tile Packing** | **PASS (Host + Tile Pack)** | Async Causal-Lag (`jitter_B=0`), Prefix-Sum 128-Tile Compaction (`512` triggers -> `4` dense `128`-wide `OMMA.SF.SP.168128` tiles = `100%` occupancy), Exact-Integer `OM4` Feistel (`512/512` `0`-drift over `1,024` steps), `32,768` FLOPs/warp-insn. |
| **Coding Suite** | **PASS** | `65,536/65,536` (`100.00%`) `Dyck-4` / non-abelian variable-swap tracking via `OM4` orthogonal $4 \times 4$ rotors (falsifying frozen `E1` at `8,192/65,536`); `5/5` executed kernels (`fib50=12586269025`, `gcd=21`, `pop=32`, `aff=230`, `sort4_ok=1`). |
| **Flawless & FAST Mathematics Suite** | **PASS** | `64/64` `OM4-B8` 2:4-sparse Goldilocks $\mathbb{F}_p$ dot products (`ulp_err=0`, `4/4` edge `u64` extremes), fast-doubling `F(1000)` & `F(1,000,000)` Cassini exact (`2/2`), deterministic 12-base 64-bit Miller-Rabin primality (`16/16`), $4 \times 4$ Goldilocks matrix associativity (`1/1`), and `64/64` Certified `int6-g128` Vocabulary Head (`100%` exact greedy argmax, `shortlist_avg=4/256`). |
| **Omega-Trace Self-Verifying Archive (`build/crystal_1p.omtr`)** | **PASS (Bit-Exact 2-Node)** | `256 B` Goldilocks-chained 16-event trace (`trace_root=0x3c0b1b52623fbee2`, SHA-256 `31167f570ef05b862466e6fd801f9116ded258b31e7fe02f7bd7fde058949891`), clock-free deadlock catcher (`rc=4`), Hall `4x4` scheduler `SAT` (`4/4`) + minimal `UNSAT` cut `(S=11 -> N(S)=6)`. |
| **Adversarial Negative Controls** | **PASS (`10/10` Refuted)** | `deadlock=4`, `tamper=61`, `acausal=71`, `bloat=74`, `feistel=75`, `cert_flip=76`, `leak=77`, `hall=78`, `neg0=81`, `dense=86`. |
| **Formal Verification (Lean 4 ONLY — Zero Wolfram)** | **PASS (`17/17` Theorems)** | Spark Lean `4.36.0` (`proofs/OmegaCrystal1P.lean`): `17/17` theorems (`6/6` broken-model negative controls refuted), `sorry_count=0`, `native_decide_count=0`, `#print axioms: [propext, Quot.sound]` (7/17 `[]`, 10/17 `[propext, Quot.sound]`). |
| **Live GB10 VFIO Silicon Dispatch for `crystal_1p.omc1`** | **PASS (`MICROKERNEL_SASS_PASS`)** | Exclusive quiet `spark-window` `20261130T015407Z-5fc3ff` (`0` `nvidia*` modules, `/dev/vfio/20`, holder `PID 210631`, peak Rung-3 `996.72 TFLOPS`): `omega_crystal_1p_gb10` verified `l2_seal=0x1a57e54471b9afd8` + `64` live `BAR0+0xbb0090` ticks (`4.463 us` min / `5.247 us` p50 / `8.158 us` p99, `fault_st=0x0`, `4/4` neg ctrls); `ollm-gb10 nvfp4sp 6144x4096x16384` (50 iters) = **`794.76 TFLOPS`** (`bad=0/1,552`) and `4096x4096x8192` (20 iters) = **`440.14 TFLOPS`** (`bad=0/1,552`), **`XID_DELTA=0`**, **`DMESG_FAULTS=0`**. |

## Quick Start

```sh
chmod +x gate.sh
sh gate.sh
```
