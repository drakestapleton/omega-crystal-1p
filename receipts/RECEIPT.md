# Omega Crystal 1P — Verification Receipt (`2026-11-29`)

- **Model Digest:** `0x4bb6e99167d6d9f1`
- **Crystal Artifact (`build/crystal_1p.omc1`, `119,592 B`):** `443598a3952e66b11bf0e8675d66e16914e1174440463d85de797210e83a2922` (bit-identical across Apple Silicon macOS and DGX Spark Linux AArch64)
- **Trace Artifact (`build/crystal_1p.omtr`, `256 B`):** `31167f570ef05b862466e6fd801f9116ded258b31e7fe02f7bd7fde058949891` (bit-identical across Apple Silicon macOS and DGX Spark Linux AArch64)
- **Lean 4.36.0 (`proofs/OmegaCrystal1P.lean`):** `17/17` theorems PASS, `sorry_count=0`, `native_decide_count=0`, `#print axioms: [propext, Quot.sound]` (7/17 `[]`, 10/17 `[propext, Quot.sound]`), `6/6` broken-model negative controls refuted. Zero Wolfram.
- **GPU Scope & Telemetry Disclosure:** Live GB10 VFIO execution of `crystal_1p.omc1` is `BLOCKED_OPERATOR_HOLD` (`Manager(Aien)` `2026-11-30T00:03:56Z` hold pending Spark reboot after `agy-helix-1pflop-v3`). Underlying `OMMA.SF.SP.168128` 2:4-sparse NVFP4 instruction rate is independently verified in `omega-helix v1.1.0` (`MICROKERNEL_SASS_PASS`, `941.17 TFLOPS`, `XID_DELTA=0`, `DMESG_FAULTS=0`).
