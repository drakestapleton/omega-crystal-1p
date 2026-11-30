# Omega Crystal 1P — Verification Receipt (`2026-11-29`)

- **Model Digest:** `0x4bb6e99167d6d9f1`
- **Crystal Artifact (`build/crystal_1p.omc1`, `119,592 B`):** `443598a3952e66b11bf0e8675d66e16914e1174440463d85de797210e83a2922` (bit-identical across Apple Silicon macOS and DGX Spark Linux AArch64)
- **Trace Artifact (`build/crystal_1p.omtr`, `256 B`):** `31167f570ef05b862466e6fd801f9116ded258b31e7fe02f7bd7fde058949891` (bit-identical across Apple Silicon macOS and DGX Spark Linux AArch64)
- **Lean 4.36.0 (`proofs/OmegaCrystal1P.lean`):** `17/17` theorems PASS, `sorry_count=0`, `native_decide_count=0`, `#print axioms: [propext, Quot.sound]` (7/17 `[]`, 10/17 `[propext, Quot.sound]`), `6/6` broken-model negative controls refuted. Zero Wolfram.
- **Live Driverless GB10 VFIO Silicon Execution (`MICROKERNEL_SASS_PASS`, `XID_DELTA=0`, `DMESG_FAULTS=0`, `nvrm_errors_delta=0`):**
  - Boot: `DGX OS GNU/Linux (Omega VFIO IORT Initrd M2)` (`0` `nvidia*` modules, `vfio-pci` on `/dev/vfio/20`, single holder `omega-vfio-compute 64 --reflex` `PID 210631`, peak Rung-3 `OMMA.SF.SP.168128` = **`996.72 TFLOPS`**, `d0=0x4a2000a0`).
  - Exclusive quiet `spark-window` `20261130T015407Z-5fc3ff` (`lock_holders_max=1`):
    1. `omega_crystal_1p_gb10` (stages `crystal_1p.omc1` `119,592 B` + `crystal_1p.omtr` `256 B`, `l2_seal=0x1a57e54471b9afd8`, `4/4` negative controls): **PASS**, `64` live `BAR0+0xbb0090` doorbell ticks at **`4.463 us` min / `5.247 us` p50 / `8.158 us` p99**, `fault_st=0x0` (`2026-11-29-crystal-1p-l2-vfio-live.json`).
    2. `ollm-gb10 nvfp4sp 6144 4096 16384 50`: **`INREG_OMMA_SP_168128 PASS`**, **`794.76 TFLOPS`** (`51.879 ms` compute / `65.937 ms` wall, `bad=0/1,552`, `ma=64, mb=128`, `2026-11-29-crystal-1p-1pflop-6144-live.json`).
    3. `ollm-gb10 nvfp4sp 4096 4096 8192 20`: **`INREG_OMMA_SP_168128 PASS`**, **`440.14 TFLOPS`** (`12.490 ms` compute / `15.045 ms` wall, `bad=0/1,552`, `ma=64, mb=128`, `2026-11-29-crystal-1p-1pflop-4096-live.json`).
  - Scope disclosure: `MICROKERNEL_SASS_PASS` (in-register SM121 `OMMA.SF.SP.168128` instruction-rate microkernel + live BAR0 doorbell co-execution; not a DRAM-bound end-to-end GEMM). `XID_BEFORE=56`, `XID_AFTER=56`, `XID_DELTA=0`, `DMESG_FAULTS=0`.
- **Real-Corpus Trained Model (`build/omega_crystal_1p_real.omc2`, `786,848 B`):** `86637d4437bc6a0ca31726da33059dc0b4998ae968122d306269b139cd8f9868` (`seal=0x8c2ed6efc6c55891`, trained on `6,329,288 B` across `303` real `.om` files in `1,006 ms`, `64` MDL macros, `256` W4 strands + `4096` trigram contexts, held-out top-1 `24.66%` / top-5 `56.32%`, `tamper_rc=61`).
- **Interactive CLI Inference & Trace (`src/crystal_infer.om`, `build/infer_trace.omtr`):** `43eb4fd191d91809077a3b7b7838d2f0e6d672b2a27ef2637dd6daef527490d8` (bit-exact across Spark `2,000,000 tok/s` and Apple Silicon `1,542,168 tok/s`; `F(1,000,000,000) mod GF_P = 13574983432680670760` in `6.24 us` with `cassini_exact=1`).
- **10,000-Step Driverless GB10 VFIO GPU Run:** See dedicated [`receipts/GTRAINB_10K_VFIO_RECEIPT.md`](GTRAINB_10K_VFIO_RECEIPT.md) (`123.340 s`, `XID_DELTA=0`, `DMESG_FAULTS=0`, held-out `8.309 -> 2.537 nats`, SHA-256 `c7a85ef967...`).
