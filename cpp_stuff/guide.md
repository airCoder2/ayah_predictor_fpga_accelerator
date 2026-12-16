# Running the ayah predictor on the ZedBoard over SSH

For a Claude agent (or anyone) working on this without help from the author.

## 0. Read this first

- **What it is:** Whisper-tiny encoder (ReLU) + ayah classifier, int8, on a ZedBoard with a 64-MAC
  accelerator. C++ in `cpp_stuff/`, VHDL in `hdl/`, Python reference in `model/`.
- **Work in a full copy of the project folder** (section 1). Much of the work may be **uncommitted**, and
  git ignores logs and most generated files (the XSAs and `data/` needed to run are exceptions, see the end of
  `.gitignore`). Do not run
  `git checkout`, `git reset` or `git clean` over it. Do not commit or push unless asked.
- **Log every prompt** with a short summary in `cpp_stuff/Software_Interactions.txt`
  (hardware work: `hdl/Hardware_interactions.txt`). This was the author's standing instruction.
- **Ask before** changing the tiling (the author draws it in `cpp_stuff/pics/`), and do not add numeric
  workarounds the author has not agreed to. Explain any approximation in plain words.

### Last known good result (on the board, 2026-12-16, clip 002145)

| Point | Cosine | Largest difference |
|---|---|---|
| conv1 | exact | 0 |
| block 0 / 1 output | 0.999846 / 0.998781 | 0.066 / 0.176 |
| block 2 / 3 output | 0.995627 / 0.997040 | 9.05 / 12.71 |
| final LayerNorm | 0.996473 | 1.84 |
| logits | 0.998140 | (nearly all differ, expected) |

`predicted class 151: surah 2, ayah 145` (correct). Total 20.2 s from conv1 to class: conv1 0.10 s, conv2 + first
LN 0.29 s, each block about 4.9 s (of which attention 3.7 s), classifier 0.08 s. The `[Error]: logits: ...
mismatches` line is only the comparison reporting that the values are not bit exact.

The classifier runs on the accelerator: int8 weights from `quantize.py classifier`, pooled input scale
`CLASSIFIER_S_IN`, one MAC per class (98 tiles), int32 logits, argmax.

## Files needed to run (all under `cpp_stuff/`)

| Path | What |
|---|---|
| `xsas/new_acc_xsa.xsa` | the accelerator hardware (contains the bitstream) |
| `scripts/test_hardware.xsa` | basic hardware used by the file server that fills the SD card |
| `data/` | model input, weights, biases, class list and expected outputs (about 54 MB) |
| `src/`, `scripts/`, `zedboard/` | the program, the build/flash scripts, SD and network libraries |

If any is missing after a clone, they were not committed or pushed: ask the author. `model/*.pt` is not in
git and is only needed to prepare another audio clip.

## Quick start: one inference

1. SSH to a Xilinx machine with a working board (section 1).
2. `cd` to the project's `cpp_stuff/` and run `. /remote/Xilinx/2020.1/Vitis/2020.1/settings64.sh`.
3. Check `src/main.cpp` has `RUN_LAYER_TESTS = false`.
4. Run the three steps under "Full run" (section 2): build, upload `data/` to the SD card, flash.
5. The answer is the line `predicted class N: surah S, ayah A`. For the default clip it must be class 151,
   surah 2, ayah 145. For your own audio, see "Another audio clip" (section 3).

## 1. Connect to a Xilinx machine over SSH

Do all the work on a `xilinx-N.ece.iastate.edu` machine that has a ZedBoard.

```sh
ssh your_username@xilinx-4.ece.iastate.edu
cd ~/machine_learning/ayah_predictor/cpp_stuff
```

- Replace `your_username` with your own university NetID. No credentials are stored here. Off campus you may
  need the university VPN (not tested).
- Your home directory is network storage, the same on every `xilinx-N`. The boards are not: each is wired
  to one machine. The project has to be **in your home**: clone the repository
  (`git clone https://github.com/airCoder2/ayah_predictor_fpga_accelerator.git`) or copy the author's folder, e.g. to
  `~/machine_learning/ayah_predictor`. If the copy brings `cpp_stuff/workspace*`, `create_vitis` rebuilds
  `workspace`; delete `workspace_file_transfer` so it is rebuilt too (both contain absolute paths).
- An agent can stay local and send one command per call. Logs written to the home directory on the remote
  side can then be read from either end:

```sh
ssh -o BatchMode=yes your_username@xilinx-4.ece.iastate.edu 'cd machine_learning/ayah_predictor/cpp_stuff && ./host_sim/run.sh'
```

`BatchMode=yes` fails at once instead of waiting for a password, so it needs SSH keys. Every `ssh` command
starts a new shell: put the `settings64.sh` line and any background server and its `kill` in the same
command, or run an interactive session.

**Which machine:** try `xilinx-4` first. **If it does not work** (cannot log in, no `/dev/ttyACM*`, no board
network link, board does not answer, or someone else is using it), try the others in order starting from 1:
`xilinx-1`, `xilinx-2`, `xilinx-3`, `xilinx-5`, ... Run the checks below on each and use the first that passes.

```sh
for n in 4 1 2 3 5 6 7 8; do
  echo "== xilinx-$n"
  ssh -o BatchMode=yes -o ConnectTimeout=10 your_username@xilinx-$n.ece.iastate.edu \
    'ls /dev/ttyACM*; ip -4 -br addr | grep 192.168.1.; who; pgrep -af "xsct|flash_vitis"'
done
```

(How many machines exist was not checked.) On a "host key changed" error, skip that machine and do not bypass
the warning. On 2026-12-16 `xilinx-4` had the network link but no `/dev/ttyACM*`.

Check before using the board (on the remote machine):

```sh
hostname -f
ls /dev/ttyACM*                      # USB link to the board
ip -4 -br addr | grep 192.168.1.     # Ethernet link to the board (board is 192.168.1.2)
who                                  # is someone else on this machine?
pgrep -af 'xsct|flash_vitis'         # is a flash already running? Never run two. Do not kill others'.
. /remote/Xilinx/2020.1/Vitis/2020.1/settings64.sh     # needed in every new shell
```

The board must be powered, set to JTAG boot, with an SD card (write protect off). That needs a person.

## 2. Scripts (run from `cpp_stuff/`)

| Script | What it does | Watch out |
|---|---|---|
| `scripts/create_vitis -xsa_path xsas/new_acc_xsa.xsa` | Recreates `workspace/` | Asks `y/N` before deleting it: pipe `echo y` |
| `scripts/flash_vitis` | `make`, program FPGA, run, print UART | **Never exits.** Use `timeout` |
| `scripts/file_transfer_vitis` | Runs a file server on the board | Never exits. Builds `workspace_file_transfer/` if missing |
| `scripts/upload_data` | Sends `data/` to the SD card | **Reformats the card first** |

When to rebuild:
- Edited an existing `.cpp`/`.h`: `flash_vitis` is enough.
- **Added or removed a source file, or new XSA:** run `create_vitis` (the makefile is not updated otherwise).

### Full run

```sh
# 1. build (a few minutes)
echo y | timeout 500 ./scripts/create_vitis -xsa_path xsas/new_acc_xsa.xsa > host_sim/create.log 2>&1
ls -l workspace/sw_test/Debug/sw_test.elf          # missing = failed, read the log

# 2. upload, only if data/ changed or the card is new
timeout 350 ./scripts/file_transfer_vitis > host_sim/ft.log 2>&1 & SERVER=$!
until grep -q 'file server started' host_sim/ft.log && ping -c1 -W1 192.168.1.2 >/dev/null; do sleep 1; done
timeout 270 ./scripts/upload_data > host_sim/upload.log 2>&1
grep -ac SUCCESS host_sim/upload.log ; grep -a 'curl: (' host_sim/upload.log   # errors show as curl lines
kill $SERVER

# 3. flash and read results
timeout 250 ./scripts/flash_vitis > host_sim/flash.log 2>&1
sed -n '/Reading from UART/,$p' host_sim/flash.log | grep -v 'Loaded /data'
```

`upload_data` exits 0 even when the upload fails, so check the log. If the `until` loop never ends, read
`host_sim/ft.log`. In step 3 `timeout` ending the command is normal; you can kill your own flash process
once `inference, conv1 to class:` appears.

If a run fails on the board (missing file, DMA error), the program starts the file server by itself.

## 3. Accuracy

### On the PC, no board needed (run this first after any change)

```sh
./host_sim/run.sh
```

It compiles the real inference code with a model of the accelerator, DMA and SD card (reads `data/`).
Accuracy lines should match the board almost exactly. **Its times mean nothing**, and it cannot catch
cache, interrupt, timing or NEON problems (the PC uses the plain C++ branches).

### On the board

`src/main.cpp`: `RUN_LAYER_TESTS = false` runs the whole chain (`src/Encoder.cpp`);
`true` runs each layer alone on reference inputs (`src/LayerTests.cpp`). The layer tests were not rerun
after being moved to that file, and they also need `05`..`15` under `data/feature_maps/`.

The log prints per block: cosine similarity, largest difference and number of values off by more than
0.001; then the logits and `predicted class N: surah S, ayah A`. The default clip is
`everyayah_dataset/002145.mp3`, so the right answer is surah 2, ayah 145.

Cosine here is `dot(a,b) / max(|a|^2, |b|^2)`, after removing the zero point.

Mismatches are expected. The known approximations:
1. `q_proj`, `v_proj`: the bias is per column but the hardware has one per MAC (row), so the scaled bias is
   added after requantization. **This is the largest error source.**
2. `fc1`: same problem, with the ReLU after the bias. The hardware output step is made `fc1Step()` times
   coarser with no ReLU; software adds the bias, ReLU and zero point. Adding the bias after a normal ReLU
   instead was tried and dropped the final cosine from 0.998 to 0.82.

To see how much each contributes (Python only, covers blocks 0-2):

```sh
cd ../model && venv/bin/python ../cpp_stuff/host_sim/ablation.py
```

### Another audio clip

```sh
cd ../model
venv/bin/python quantize.py model_input <path relative to model/>
venv/bin/python quantize.py conv1_features          # the conv1 check uses this
rm ../quantized_data/model_input_valid_length.bin ../quantized_data/feature_maps/17_chain_features/logits_int32.bin
venv/bin/python export_block_data.py                # references, prints the Python int8 prediction
cd ../cpp_stuff
cp ../quantized_data/model_input_*.bin data/
cp ../quantized_data/feature_maps/01_conv1_features/* data/feature_maps/01_conv1_features/
cp ../quantized_data/feature_maps/17_chain_features/* data/feature_maps/17_chain_features/
```

Then upload and flash. This overwrites the reference clip, so the other per-layer references no longer
match its input. To go back, repeat with `everyayah_dataset/002145.mp3`.

Accuracy over many clips has only been measured in Python (`model/Interactions.txt`: int8 top-1 about
78% on 500 EveryAyah clips). The board's two approximations are **not** included in that number.

## 4. Profiling

- The log already prints conv1, conv2, each block split into q/k/v, attention, out_proj, fc1, fc2, then the
  classifier and the total. SD card loading is not included.
- Add more with `Timer` from `src/Utils.h`: `Timer t("x"); t.start(); ...; t.stop(); t.milliseconds`.
  Printing takes time, so print outside the timed region.
- Parallel vs sequential: the layer tests run most layers both ways.
- Accelerator time alone: run a layer with a null software object, e.g. `runQKt(data, 0, nullptr)`.
  "software left over" in the layer tests is CPU work not hidden behind the accelerator.
- Run twice before comparing; differences of a few percent can come from unrelated code changes.

### Where the time goes, and ideas not yet tried
- **Attention is about 73%**: `softmax * V` in software on one A9 core (`src/layers/AttentionV.cpp`).
  Ideas: use the second core, or quantize P so the MACs can do `P*V` (changes the numerics).
  **The author asked for this to be raised at the end of the project.**
- Softmax waits for all 8 tiles of a row group by the author's choice; per tile was about 3% faster.
- Between layers, `Encoder.cpp` copies and quantizes buffers on the CPU, not in parallel (not profiled).
- A per column bias in hardware would remove both approximations.

## 5. Hardware notes (if the XSA is rebuilt)

- Current XSA: `xsas/new_acc_xsa.xsa`. Needs `INPUT_ADDR_WIDTH` 18, `INPUT_BRAM_ADDR_WIDTH` 16, and
  `axi_cdma_0/cdma_introut` wired to `IRQ_F2P`.
- Address map in `src/hw/Accelerator.h`: filters `0x40000000`, outputs `0x40020000`, inputs `0x40040000`,
  registers `0x4C000000`. It must match the block design.
- Timing: read `*_timing_summary_postroute_physopted.rpt`, not the `_routed` one.
- Check that block design settings really changed: VHDL defaults can be overridden by the block.

## 6. Troubleshooting

| Symptom | Likely cause |
|---|---|
| `CDMA: no interrupt` | interrupt not connected in the XSA |
| `accelerator never became idle` | wrong tile config, or XSA does not match the software |
| `Failed to open /data/...` | file not uploaded, run step 2 |
| conv1 fails with many mismatches | address widths in the block design (this happened) |
| `undefined reference` for a new function | run `create_vitis` again |
| `ff.h: No such file` | workspace creation was incomplete, run `create_vitis` again |
| No UART output | board power, jumpers, USB, or another process holding JTAG |
