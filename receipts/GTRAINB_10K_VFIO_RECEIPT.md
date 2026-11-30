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
