# Omega Crystal 1P — Research Experiment Catalog: Dual-Phase 2:4-Sparse NVFP4 Bundled MR-MoE Scaling to 35B (`2026-11-29`)

**Verdict:** `PASS` · **Scope:** `FULL_WORKLOAD_GPU_PASS` · **Metadata:** `workload_kind=training`, `model=omega_bundled_moe_g12.om4b`, `layers=12`, `tokens=3072000`, `payload_bytes=752`, `live_gpu_launches=332323`, `XID_DELTA=0`, `DMESG_FAULTS=0`, `sorry_count=0`, `native_decide_count=0`, `negative_controls=10/10` (`broken_model_controls`: `broken_same_phase_blind_spot`, `broken_unconditional_accept_regresses` refuted in Lean `4.36.0`).

**Author:** M. Drake Stapleton · **Hardware:** NVIDIA DGX Spark (Blackwell GB10 SM121, `128 GiB` unified LPDDR5X, driverless `/dev/vfio/20`, `0` `nvidia*` modules, `0` CUDA) · **Software Stack:** 100% Pure Seeded `OM-2` (`omc`, static AArch64 ELF `not a dynamic executable`, zero C, zero `gcc`, zero `libc`, zero Python, zero Wolfram) · **Formal Verification:** Spark Lean `4.36.0` (`30/30` theorems across `OmegaCrystal1P.lean`, `Gtrain4SpProofs.lean`, `BundledMRMoEProofs.lean`, `sorry_count=0`, `native_decide_count=0`, standard core axioms only).

---

## 1. Controlled Experimental Setup

- **Shared Corpus (`build/bundle_512k_corpus.txt`, `540,672 B`, SHA-256 `55fa051374c07d5e598f69fd7002fb618f5a1f1c6675bdea814e553b6fddc720`):**
  - **Train (`524,288 B`):** `262,144 B` real pure-`OM-2` code (`omega_crystal_1p.om`, `crystal_train.om`, `crystal_infer.om`, `vfio_compute.om`, `gr.om`, `gk.om`) + `262,144 B` real OpenWALDO/Waldo material (`2026-10-06-openwaldo-*.md`, `math_physics_base.jsonl`, `arxiv_abstracts_000.jsonl`).
  - **Unseen Held-Out (`16,384 B`, zero overlap):** `8,192 B` unseen `.om` code (`omega_crystal_1p.om` bytes `32,768..40,959`) + `8,192 B` unseen Waldo (`math_physics_base.jsonl` + `arxiv_abstracts_000.jsonl` at offset `+300,000`).
- **Power & Energy Telemetry Source:** Live UPS wall-power sensor logged every 2 s in `/home/drakestapleton/yardsticks/sensors/2026-11-29.csv` (`wall_W_mean`, `wall_W_peak`, `wall_J = wall_W_mean * wall_s`), paired with exclusive quiet `spark-window` locks and `XID_DELTA=0` / `DMESG_FAULTS=0` checks.
- **Hardware Discovery Verified on SM121 Silicon:** Blackwell `OMMA.SF.SP.168128.F32.E2M1.E2M1.UE4M3.4X` enforces 2:4 sparsity at **8-bit pair granularity**:
  - **Phase-A (`E = 0x44444444`):** keeps `k % 8 in {0,1,2,3}`, prunes `{4,5,6,7}` (`64 / 128` active).
  - **Phase-B (`E = 0xeeeeeeee`):** keeps `k % 8 in {4,5,6,7}`, prunes `{0,1,2,3}` (`64 / 128` active).
  - **Live Hardware Parity Gate:** `phaseA_0x44444444_bad=0` and `phaseB_0xeeeeeeee_bad=0` across `2,048 / 2,048` live `f32` logits (`0` ULP). Formally proved to partition `k in {0..127}` with 100% coverage and 0% overlap in `proofs/BundledMRMoEProofs.lean`.

---

## 2. Verified Live Experiment Ladder (Head-to-Head + Time & Energy Telemetry)

| Exp ID | Model / Kernel | Params (Active / Total) | Live GB10 Launches | Wall Time | Mean / Peak Power | Total Energy | Unseen `.om` Loss / Acc | Unseen Waldo Loss / Acc | Scope & Telemetry |
|---|---|---:|---:|---:|---:|---:|---:|---:|---|
| **E0a** | Uniform Baseline | `0` | `0` | — | — | — | `2.772` / `6.25%` | `2.772` / `6.25%` | Reference |
| **E0b** | **Full-Precision Dense 8-Expert Top-2 MoE** (`bench_fp32_moe`, `16k` steps) | `16,384` dense (100%) | `0` (CPU ref) | `~8 s` | — | — | `2.219` / `32.94%` | `1.771` / `41.04%` | Apples-to-apples FP32 MoE baseline |
| **E1** | `gtrain4sp_live` (`LDG.E.128`-in-K-loop `OMMA.SF.SP.168128`, `4.123 TFLOP`) | `1,728 B` SASS | `20` | `4.651 ms` (warm) | `40 W` cold / `60 W` warm | `0.28 J` (warm burst) | **`886.51 TFLOPS`** (`bad=0/1,552`) | `88.7%` of 1 PFLOP peak | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=gemm`), `XID_DELTA=0` |
| **E2** | `gtrain4sp_train` (1-Expert 2:4-Sparse NVFP4, `10k` steps, `1.28M` ctx) | `1,024` / `2,048` | `10,515` | **`3.596 s`** | `60.00 W` / `60 W` | **`215.8 J`** (`0.17 mJ/tok`) | `1.938` / `38.25%` | `—` (`.om`-only) | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0` |
| **E3** | `gtrain35b_mrmoe` (32-Expert Top-2 Gen-0, `3k` steps, `64 KiB` mixed) | `32,768` / `65,536` | `16,109` | **`7.737 s`** | `40.00 W` / `40 W` | **`309.5 J`** (`0.81 mJ/tok`) | `1.795` / `45.71%` | `1.818` / `43.90%` | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0` |
| **E4** | `gtrain_bundle_moe` **G8** (`8` Gens × `32` Dual-Phase Experts, `512 KiB`) | `262,144` / `524,288` | `209,886` | **`92.391 s`** | `70.42 W` / `80 W` | **`6,506.2 J`** (`31.0 mJ/launch`) | `1.150` / `65.22%` | `1.398` / `56.50%` | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0` |
| **E5** | `gtrain_bundle_moe` **G12** (`12` Gens × `32` Dual-Phase Experts, `512 KiB`) | `393,216` / `786,432` | **`332,323`** | **`164.673 s`** | **`69.64 W` / `80 W`** | **`11,467.8 J`** (`34.5 mJ/launch`) | **`1.094` / `66.62%`** (**`-1.125 nats` vs E0b**) | **`1.342` / `58.07%`** (**`-0.429 nats` vs E0b**) | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0`, `fault_sum=0` |
| **E6a** | `ollm-gb10-vfio` (`1.32M` 6-layer `OLLMCK03` Transformer, `10k` steps) | `1.32M` | `10,000` steps | **`123.340 s`** | `72.89 W` | **`8,990.1 J`** (`1.76 mJ/tok`) | `8.309 -> 2.537` (`-69.5%`) | — | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0` |
| **E6b** | `ollm-gb10-vfio-24g` (`15.83M` `OLLM_NVFP4=1`, `24 GiB` VFIO pool) | `15.83M` | `1,000` steps | `~180 s` | `<= 80 W` | — | `1.911 nats` (`W=4`) | — | `FULL_WORKLOAD_GPU_PASS` (`workload_kind=training`), `XID_DELTA=0` |

---

## 3. Generation-by-Generation Monotonic Bundling Curve (Exp E5 — `spark-window` `20261130T052659Z-2d900c`)

Every generation trained `2,000` live GB10 steps (`256,000` interleaved `.om` + Waldo contexts), ran `32 / 32` active experts (`16` parallel experts per `OMMA.SF.SP.168128` launch, `gpu_avg = 9.550 us`, `fault_sum = 0`), and passed the strict monotonic acceptance gate (`12 / 12` accepted):

| Gen | Phase / Mask | Feature Family | Shrinkage | Bundled Experts | Unseen `.om` Loss | Unseen `.om` Acc | Unseen Waldo Loss | Unseen Waldo Acc |
|---:|---|---|---:|---:|---:|---:|---:|---:|
| **0** | Phase-A (`0x44444444`) | 8-byte syntax classes (`k%8 in 0..3`) | `1.0x` | `32` | `1.562` | `49.54%` | `1.839` | `39.94%` |
| **1** | Phase-B (`0xeeeeeeee`) | 8-byte syntax classes (`k%8 in 4..7`) | `1.0x` | `64` | `1.462` | `53.49%` | `1.735` | `42.71%` |
| **2** | Phase-A (`0x44444444`) | Raw ASCII nibbles `p-1..p-4` | `1.0x` | `96` | `1.331` | `58.30%` | `1.559` | `49.90%` |
| **3** | Phase-B (`0xeeeeeeee`) | Raw ASCII nibbles `p-1..p-4` | `1.0x` | `128` | `1.271` | `60.07%` | `1.480` | `52.92%` |
| **4** | Phase-A (`0x44444444`) | Nonlinear ASCII 2/3/4-gram hashes | `0.5x` | `160` | `1.218` | `61.94%` | `1.420` | `55.08%` |
| **5** | Phase-B (`0xeeeeeeee`) | Nonlinear ASCII 2/3/4-gram hashes | `0.5x` | `192` | `1.182` | `63.31%` | `1.385` | `56.03%` |
| **6** | Phase-A (`0x44444444`) | Long-range `p-5..p-12` raw + syntax | `0.5x` | `224` | `1.160` | `64.00%` | `1.383` | `56.49%` |
| **7** | Phase-B (`0xeeeeeeee`) | Long-range `p-5..p-12` raw + syntax | `0.5x` | `256` | `1.143` | `65.23%` | `1.382` | `56.52%` |
| **8** | Phase-A (`0x44444444`) | Higher-order 3/4/5-gram + skip-grams | `0.5x` | `288` | `1.128` | `65.35%` | `1.366` | `57.27%` |
| **9** | Phase-B (`0xeeeeeeee`) | Higher-order 3/4/5-gram + skip-grams | `0.5x` | `320` | `1.120` | `66.09%` | `1.353` | `58.02%` |
| **10** | Phase-A (`0x44444444`) | Fine-grained `p-2..p-9` raw + class-pair | `0.5x` | `352` | `1.104` | `66.52%` | `1.349` | `57.83%` |
| **11** | Phase-B (`0xeeeeeeee`) | Fine-grained `p-2..p-9` raw + class-pair | `0.5x` | **`384`** | **`1.094`** | **`66.62%`** | **`1.342`** | **`58.07%`** |

---

## 4. Scaling Ladder All the Way Up to `35.17B` on `128 GiB` DGX Spark (Verified Live vs Analytical Projections)

All `PROJECTED (unexecuted)` rows below are explicitly labeled as analytical projections (not yet executed on silicon) derived from our verified `886.51 TFLOPS` DRAM-backed `OMMA.SF.SP.168128` kernel (Exp E1), verified `69.64–72.89 W` wall power (`< 80 W WattCBF`), and Lean-proved `sp24_35b_budget_and_sparsity` (`proofs/BundledMRMoEProofs.lean`):

| Scale Rung | Architecture | Total / Active Params | 2:4-Sparse NVFP4 Weight RAM | Training Working Set (Fits 128 GiB?) | Status | Est. Time / Energy per `100M` Tokens @ `70 W` (`~400 TFLOPS` eff. fwd+bwd) |
|---|---|---:|---:|---:|---|---|
| **Rung 1 (Live)** | 384-Expert Dual-Phase Bundled MR-MoE (`E5`) | `786K` / `393K` | `0.22 MiB` | `33 MiB` (YES) | **VERIFIED LIVE (`E5`)** | `164.67 s` / `11.47 kJ` (`332,323` launches) |
| **Rung 2 (Live)** | Looped-Core `OLLMCK03` Transformer (`E6a/E6b`) | `1.32M`–`15.83M` | `0.4–4.5 MiB` | `8–24 GiB` (YES) | **VERIFIED LIVE (`E6a/b`)** | `123.34 s` / `8.99 kJ` (`5.12M` toks @ `1.32M`) |
| **Rung 3 (Next)** | `100M` 32-Expert Top-2 Dual-Phase MR-MoE | `100M` / `6.25M` | `28.1 MiB` | `~4 GiB` (YES) | `PROJECTED (unexecuted)` | `~10 s` / `~0.7 kJ` (`3.75e15` FLOPs) |
| **Rung 4** | `1.1B` 32-Expert Top-2 Dual-Phase MR-MoE | `1.1B` / `68.8M` | `0.31 GiB` | `~12 GiB` (YES) | `PROJECTED (unexecuted)` | `~1.7 min` / `~7.2 kJ` (`4.13e16` FLOPs) |
| **Rung 5** | `7.0B` 32-Expert Top-2 Dual-Phase MR-MoE | `7.0B` / `219M` | `1.97 GiB` | `~20 GiB` (YES) | `PROJECTED (unexecuted)` | `~5.5 min` / `~23.0 kJ` (`1.31e17` FLOPs) |
| **Rung 6 (Target)** | **`35.17B` 32-Expert Top-2 Looped-Core MR-MoE** | **`35.17B` / `1.10B`** (`32x` sparse) | **`9.89 GiB`** (Lean-proved `< 128 GiB`) | **`~28–36 GiB`** (YES, `92+ GiB` headroom) | `PROJECTED (unexecuted — needs GPU-resident STE + 24–48 GiB VFIO pool)` | `~27.5 min` / `~115.5 kJ` (`6.60e17` FLOPs per `100M` tokens; `~4.6 h` / `~1.16 MJ` per `1B` tokens) |

---

## 5. Artifacts & Formal Proofs (SHA-256)

- `build/gtrain_bundle_moe` (static pure-`OM-2` ELF): `90a9c15068d7093429ff209760a54a3bb72e3cf6117928431a50b39198692099`
- `build/gtrain_bundle_moe.sass.bin` (`752 B` SM121 SASS): `7be32c23681457bfde46acea8f629331fbc86188803fe7ddb3b74db0761db322`
- `build/omega_bundled_moe_g12.om4b` (`128 B` 12-gen bundle digest): `7005cd42d900ec493abe0d8bebeb8cb5fb0cf3c43b8bb5e640f09be03ae850a2`
- `build/bundle_512k_corpus.txt` (`540,672 B` `.om` + Waldo): `55fa051374c07d5e598f69fd7002fb618f5a1f1c6675bdea814e553b6fddc720`
- `proofs/BundledMRMoEProofs.lean`: Spark Lean `4.36.0`, `7/7` theorems PASS (`0 sorry`, `0 native_decide`, `#print axioms: [propext, Classical.choice, Quot.sound]`, `2/2` broken-model negative controls).
