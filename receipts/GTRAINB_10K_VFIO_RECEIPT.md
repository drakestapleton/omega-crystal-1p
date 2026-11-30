# Omega Crystal 1P — 10,000-Step Driverless GB10 VFIO GPU Training Receipt (`2026-11-29`)

**Verdict:** `PASS` · **Scope:** `FULL_WORKLOAD_GPU_PASS` · **Metadata:** `workload_kind=training`, `model=crystal_1p_loop_10k.ck`, `layers=6`, `tokens=5120000`, `payload_bytes=32505856` (`1,320,064`-param Looped-Core `OLLMCK03` Transformer, `V=4096 T=64 D=128 H=4 F=512 L=4 LP=1 LC=2 NP=2`, `B=8`, `10,000` BF16 Tensor Core steps) · **Telemetry:** `XID_DELTA=0`, `DMESG_FAULTS=0`, `nvrm_errors_delta=0`, `fault=0x00000000`

- **Binary:** `build/ollm-gb10-vfio` (`2.0 MiB` static AArch64 ELF, `not a dynamic executable`, `0` `nvidia*` modules, `0` CUDA, `0` C, `0` `libc`, `0` Python, `0` Wolfram; `/dev/vfio/20`, 5-level Blackwell GMMU `8 GiB` / `16 PD0s`).
- **Window & Energy:** Exclusive quiet `spark-window` `20261130T024709Z-e2b86c` (`lock_holders_max=1`, `wall_W_mean=72.89 W`, `wall_J=8,990.1 J`, `seconds=123.340 s`, raw yardstick receipt `/home/drakestapleton/yardsticks/receipts/2026-11-29-crystal-1p-vfio-gtrainb-10k.json`).
- **Trained Checkpoint:** `train_ollm/crystal_1p_loop_10k.ck` (`31 MiB`, SHA-256 `c7a85ef9673d06d6083d3d0dc923a8f34a1f9f8027cecc24d696ccf6e1fd68cf`).
- **Training Loss Curve (`100 -> 10,100`, `12.33 ms/step`, `41,511 tok/s`):** `4.836442` (step 100) → `3.327158` (1k) → `2.649549` (2k) → `2.340370` (3k) → `1.973844` (5k) → `1.918186` (10k) → **`1.153455 nats`** (10.1k).
- **Exact `f64` Unseen Held-Out Evaluation (`ollm-cert eval`, `W=32`):** **`2.537395 nats` (`1.616448 bpb`)** — **`-5.771 nats` (`-69.5%`)** total drop from Step 0 (`8.308724 nats` / `5.293075 bpb`).
- **Hardware Shutdown:** `gsp_unload_ok mb0=0xc58f40c8 cpuctl=0x00000180`, `XID_BEFORE=56`, `XID_AFTER=56`, `XID_DELTA=0`, `DMESG_FAULTS=0`.

## Follow-Up: `24 GiB` (`48 PD0s`) VFIO Pool Fix & `15.83M` `OLLM_NVFP4=1` Run (`crystal_1p_15m_nv4.ck`)

- **Fix:** Raised `ollm-gb10-vfio` pool from `8 GiB` (`16 PD0s`, which hit `stage 39 err -22`) to **`24 GiB` (`48 PD0s`)** (`build/ollm-gb10-vfio-24g`, `2.0 MiB` static ELF, `gmmu_5lvl_ok bytes=25769803776` in `210 ms`).
- **Run (`spark-window` `20261130T031617Z-47f404`, `OLLM_NVFP4=1`, `0` `nvidia*` modules, `0` CUDA):** Trained `15,833,472`-param looped-core `OLLMCK03` (`B=64, T=256 = 16,384` toks/step) for **`1,000` steps (`16,384,000` tokens)**: `T 200 = 1.285217`, `T 400 = 1.225571`, `T 600 = 1.469812`, `T 800 = 1.302481`, `T 1000 = 1.363148 nats`.
- **Saved Checkpoint & Exact `f64` Eval:** `train_ollm/crystal_1p_15m_nv4.ck` (`363 MiB`, SHA-256 `172f749d05ba950b8bbd5955768ea302061964e18e1b4293359193c515f4f941`), `ollm-cert eval` (`W=4`): **`1.910594 nats` (`1.334543 bpb`)**, `XID_DELTA=0`. *(Honest note: unshuffled sequential corpus without Arboris rehearsal slightly overfit vs. `1.825` baseline; `pkill`ing before `gsp_unload_ok` reset the SoC and is now captured as a permanent guardrail in `nvidia-gb10/SKILL.md` `e82df50`.)*

## Live Driverless GB10 VFIO DRAM-Backed 2:4-Sparse `OMMA.SF.SP.168128` (`src/gtrain4sp_live.om`)

- **Verdict:** `PASS` · **Scope:** `FULL_WORKLOAD_GPU_PASS` · **Metadata:** `workload_kind=gemm`, `kernel=gtrain4sp_live`, `payload_bytes=1728`, `insns=108`, `omma_sp=16`, `ldg_e=21`, `bad_insns=0` (`nvdisasm -b SM121`) · **Telemetry:** `XID_BEFORE=0`, `XID_AFTER=0`, `XID_DELTA=0`, `DMESG_FAULTS=0`, `NVIDIA_MODS=0`, `fault=0x00000000`.
- **Window & Holder:** Exclusive quiet `spark-window` `20261130T041415Z-e3a543` (`omega-vfio-compute 64 --reflex` `PID 93084`, `/tmp/omega_vfio_kern.shm`, `0` `nvidia*` modules, `0` CUDA, `0` C, `0` `libc`, `0` Python, `0` Wolfram).
- **Double-Buffered Software Pipeline:** Ping-pong async `LDG.E.128` + `LDG.E` inside the K-loop on scoreboards `0` & `2` (`96` GPRs, `192` warps, `128` threads/CTA) overlapped directly with `16 x OMMA.SF.SP.168128.F32.E2M1.E2M1.UE4M3.4X` per loop iteration (`2` K-tiles/branch).
- **Adversarial Negative Controls (`3/3` PASS):** `csz=100` rejected (`status=22`); `A=0` exact `0.0` (`1,552/1,552`, `bad=0`); `1x` vs `2x` scale linearity (`128.0 = 0x43000000` vs `256.0 = 0x43800000`, `1,552/1,552`, `bad=0`).
- **Live Measured Performance:** `4,096` K-tiles × `20` iterations = **`4,123,168,604,160` FLOPs** in **`10,831 us`** (`380.68 TFLOPS` cold-clock) and **`4,651 us` (`4.651 ms`) = `886.51 TFLOPS`** warm-clock (`88.7%` of 1 PFLOP GB10 peak, `spark-window` `20261130T050641Z-f9923a`, `verdict: "quiet machine"`), **`1,552/1,552` exact `f32` (`262144.0 = 0x48800000`, `bad=0`)**.
- **Artifacts (Spark static ELF `not a dynamic executable`):**
  - `build/gtrain4sp_live` SHA-256: `0285c04c81c1fa50294e1e38c56ef88bdcaeb57d9d7752b6cd89b9b0087ab9a3`
  - `build/gtrain4sp_live.sass.bin` (`1,728 B`) SHA-256: `66cc6c9b10bc1df74ae0f79e42656531a70b9a6d1d2545e7232072f1883321af`

## Sustained 10,000-Step Live Driverless GB10 VFIO 2:4-Sparse `OMMA.SF.SP.168128` Neural Training (`src/gtrain4sp_train.om`)

- **Verdict:** `PASS` · **Scope:** `FULL_WORKLOAD_GPU_PASS` · **Metadata:** `workload_kind=training`, `model=gtrain4sp_om_syntax.om4s`, `layers=1`, `tokens=1280000`, `payload_bytes=816`, `live_gpu_launches=10515` · **Telemetry:** `XID_BEFORE=0`, `XID_AFTER=0`, `XID_DELTA=0`, `DMESG_FAULTS=0`, `NVIDIA_MODS=0`, `fault_sum=0`.
- **Window & Holder:** Exclusive quiet `spark-window` `20261130T050641Z-f9923a` (`verdict: "quiet machine"`, `held_s=9`, `mem_avail_kB: 47345124 -> 47344840`, `omega-vfio-compute 64 --reflex` `PID 75277`, `/tmp/omega_vfio_kern.shm`, `0` `nvidia*` modules, `0` CUDA, `0` C, `0` `libc`, `0` Python, `0` Wolfram).
- **Hardware Parity & Negative Controls:** `2,048 / 2,048` live Blackwell SM121 `OMMA.SF.SP.168128` `f32` logits matched exact host reference with **`parity_bad=0`** (`0` ULP error, confirming SM121 `E2M1` 2:4 pair-sparsity `E=0x44444444`); `csz=100 -> status=22`; `W=0 -> bad=0/2,048`.
- **Sustained Throughput & GPU Latency (`10,000` steps, `1,280,000` real `.om` contexts, `10,515` live GPU launches):**
  - **Wall time:** `3,596 ms` (`3.596 s`) → **`355,951` contexts/s**, **`2,924` live GPU launches/s**.
  - **Live GB10 GPU Kernel Latency:** `tot = 103.450 ms`, `min = 6.848 us`, **`avg = 9.838 us`**, `max = 306.850 us`, **`fault_sum = 0`**.
- **Convergence (`src/omega_crystal_1p.om`, `32,760` train / `8,192` unseen held-out, `16` syntax classes, LR decay `2.0 -> 0.25`):**
  - **Train Loss & Acc:** `2.772` (`7.81%`, step 0) → `2.599` (`22.65%`, 2k) → `1.827` (`42.18%`, 4k) → **`1.175 nats` (`62.50%`, 6k)** → `1.747` (`37.50%`, 8k) → `1.968` (`37.50%`, 10k).
  - **Unseen Held-Out Eval (live on GB10 `OMMA.SF.SP.168128`, `8,192` samples):** `2.772` (`26.78%`, step 0) → `2.045` (`36.12%`, 2k) → `1.985` (`37.65%`, 4k) → **`1.938 nats` (`38.25%`, 6k, `-30.1%`)** → `1.990` (`36.03%`, 8k) → `1.985` (`36.29%`, final, `692 / 1,024` active nonzero 4-bit E2M1 weights).
- **Post-Training Warm-Clock 1 PFLOP DRAM-Backed Stress (`./build/gtrain4sp_live`, same window):** **`886.51 TFLOPS`** (`4.123 TFLOP` in `4.651 ms`, `LDG.E.128` inside K-loop, **`1,552/1,552` exact `f32`, `bad=0`**).
- **Artifacts (Spark static ELF `not a dynamic executable`):**
  - `build/gtrain4sp_train` SHA-256: `473538ec8af480dc9df7dc2e319c8129684cb4447a1a8f35b9660ff236f1a7e2`
  - `build/gtrain4sp_train.sass.bin` (`816 B`) SHA-256: `70c482b71604de42ef9f4a5fb2a7da9a437db7a08078850905a4789346938192`
  - `build/gtrain4sp_om_syntax.om4s` (`704 B` trained 2:4-sparse NVFP4 checkpoint) SHA-256: `8057b05526582203e733b4d519331a2c25a16f04118b59d64f103ca08eb8d1d3`

## Live 32-Expert Top-2 MR-MoE 2:4-Sparse `OMMA.SF.SP.168128` Training on `.om` + Waldo Material (`src/gtrain35b_mrmoe.om`)

- **Verdict:** `PASS` · **Scope:** `FULL_WORKLOAD_GPU_PASS` · **Metadata:** `workload_kind=training`, `model=mrmoe32_sp24.om4m`, `experts=32`, `topk=2`, `parallel_experts_per_launch=16`, `tokens=384000`, `payload_bytes=752`, `live_gpu_launches=16109` · **Telemetry:** `XID_BEFORE=0`, `XID_AFTER=0`, `XID_DELTA=0`, `DMESG_FAULTS=0`, `NVIDIA_MODS=0`, `fault_sum=0`.
- **Window & Holder:** Exclusive quiet `spark-window` `20261130T051451Z-5af3c4` (`omega-vfio-compute 64 --reflex` `PID 75277`, `/tmp/omega_vfio_kern.shm`, `0` `nvidia*` modules, `0` CUDA, `0` C, `0` `libc`, `0` Python, `0` Wolfram).
- **35B-Scale Memory Spec (Architectural Projection, Not 35B Trained Here):** `35,165,241,344` total routed params / `1,098,913,792` active per token (`32x` fewer FLOPs/tok than dense 35B) = `9.89 GiB` in 2:4-sparse NVFP4 (fits `128 GiB` Spark). **Live trained model here:** `32`-expert Top-2 MR-MoE (`65,536` master weights / `32,768` active 2:4-sparse E2M1 weights, `16` distinct experts executed in parallel per `OMMA.SF.SP.168128` launch).
- **Hardware Parity & Expert Routing:** `2,048 / 2,048` live `f32` logits matched exact host reference (`parity_bad=0`, `0` ULP); **`32 / 32` active experts** (zero router collapse).
- **Mixed `.om` + Waldo Corpus (`build/mrmoe_waldo_om_corpus.txt`, `65,536 B`, SHA-256 `250fd8faab475f1c7b878ac434e24f57807d6bf21525258b17baaaf0bba11020`):** `49,144 B` train (`src/omega_crystal_1p.om` + OpenWALDO provenance/reports + Waldo `math_physics_base.jsonl` + `arxiv_abstracts_000.jsonl`) / `8,192 B` unseen `.om` held-out / `8,192 B` unseen Waldo held-out (zero overlap).
- **Convergence (`3,000` steps, `384,000` contexts, `16,109` live GPU launches in `7,737 ms` = `49,631` tok/s wall, `gpu_avg = 10.801 us`):**
  - **Train:** `2.772` (`7.81%`, step 0) → `1.246` (`60.93%`, 1.2k) → **`0.730 nats` (`79.68%`, 2.4k)** → `0.952` (`74.21%`, 3k).
  - **Unseen `.om` Held-Out (live GB10):** **`2.772 -> 1.795 nats`** (`-35.2%`), top-1 **`26.78% -> 45.71%`** (`+7.46%` over 1-expert model).
  - **Unseen Waldo Held-Out (live GB10):** **`2.772 -> 1.818 nats`** (`-34.4%`), top-1 **`11.77% -> 43.90%`** (`3.73x` lift).
- **Artifacts (Spark static ELF `not a dynamic executable`):**
  - `build/gtrain35b_mrmoe` SHA-256: `9988da482c259a1373db100b0ce0b6e569e75931220aab132be11b9e0ce8bdb0`
  - `build/gtrain35b_mrmoe.sass.bin` (`752 B`) SHA-256: `7be32c23681457bfde46acea8f629331fbc86188803fe7ddb3b74db0761db322`
  - `build/mrmoe32_sp24.om4m` (`2,112 B`) SHA-256: `4639e4bbe189b93e8d4a078eca05ec5b6580d03c3f7c5e5537fca3ff69a5efac`
