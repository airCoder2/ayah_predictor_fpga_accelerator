"""Run the float ayah model on 100 random clips from tarteel-ai/tlog.

TLOG has no test split (only "clean" and "unclean"), so clips are drawn
uniformly at random from "clean". The true surah/ayah comes from the file name:
surahNum_ayahNum_id.flac

Needs `hf auth login` once. Downloaded clips are cached in test_samples/.

With --audio-dir, runs local recordings instead of TLOG. Name each file
surah.ayah.ext, for example 16.30.m4a
"""

import argparse
import io
import json
import random
import re
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

import av
import librosa
import numpy as np
import pyarrow.parquet as pq
import torch
import torch.nn.functional as F
from huggingface_hub import HfFileSystem
from transformers import WhisperProcessor

# Same architecture and settings as the single-file inference script
from inference_ayah import AyahClassifier, MODEL_ID, MODEL_PATH, MAPPING_PATH, TOP_K

HERE = Path(__file__).resolve().parent
SHARD_PATTERN = "datasets/tarteel-ai/tlog/data/clean-*.parquet"


def download_samples(num_samples, seed, out_dir):
    """Pick random rows of the clean split and save their audio to out_dir."""
    done = out_dir / "files.json"
    if done.exists():
        return [out_dir / name for name in json.loads(done.read_text())]

    out_dir.mkdir(parents=True, exist_ok=True)
    fs = HfFileSystem()
    shards = sorted(fs.glob(SHARD_PATTERN))
    rng = random.Random(seed)

    def read_footer(shard):
        with fs.open(shard, "rb", block_size=2**16) as f:
            return pq.read_metadata(f)

    print(f"Reading the row counts of {len(shards)} shards...")
    with ThreadPoolExecutor(8) as pool:
        footers = list(pool.map(read_footer, shards))

    # Uniform sample of global row numbers, grouped by (shard, row group)
    total_rows = sum(m.num_rows for m in footers)
    picks = sorted(rng.sample(range(total_rows), num_samples))
    wanted = {}
    start = 0
    for shard, meta in zip(shards, footers):
        for group in range(meta.num_row_groups):
            size = meta.row_group(group).num_rows
            rows = [p - start for p in picks if start <= p < start + size]
            if rows:
                wanted[(shard, group)] = rows
            start += size

    def fetch(item):
        (shard, group), rows = item
        with fs.open(shard, "rb") as f:
            table = pq.ParquetFile(f).read_row_group(group, columns=["audio"])
        names = []
        for row in rows:
            audio = table.column("audio")[row].as_py()
            name = Path(audio["path"]).name
            (out_dir / name).write_bytes(audio["bytes"])
            names.append(name)
        return names

    print(f"Downloading {num_samples} clips out of {total_rows}...")
    names = []
    with ThreadPoolExecutor(8) as pool:
        for i, result in enumerate(pool.map(fetch, wanted.items()), 1):
            names += result
            if i % 20 == 0:
                print(f"  {i}/{len(wanted)} row groups")

    done.write_text(json.dumps(names))
    return [out_dir / name for name in names]


def load_audio(path):
    """Return the clip as 16 kHz mono float32."""
    if path.suffix.lower() != ".m4a":
        return librosa.load(io.BytesIO(path.read_bytes()), sr=16000, mono=True)[0]

    # soundfile can't read m4a, so decode it with PyAV
    resampler = av.AudioResampler(format="flt", layout="mono", rate=16000)
    chunks = []
    with av.open(str(path)) as container:
        for frame in container.decode(audio=0):
            chunks += [out.to_ndarray()[0] for out in resampler.resample(frame)]
        chunks += [out.to_ndarray()[0] for out in resampler.resample(None)]
    return np.concatenate(chunks)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--num-samples", type=int, default=100)
    parser.add_argument("--seed", type=int, default=42)
    parser.add_argument("--conv-activation", choices=["relu", "gelu"], default="relu",
                        help="activation after conv1/conv2 (gelu only for comparison)")
    parser.add_argument("--audio-dir", type=Path,
                        help="run the recordings in this folder instead of TLOG")
    args = parser.parse_args()

    if args.audio_dir:
        files = sorted(
            (p for p in args.audio_dir.iterdir() if p.is_file()),
            key=lambda p: [int(x) for x in re.split(r"[._]", p.stem)[:2]],
        )
    else:
        out_dir = HERE / "test_samples" / f"n{args.num_samples}_seed{args.seed}"
        files = download_samples(args.num_samples, args.seed, out_dir)

    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    mapping = json.loads((HERE / MAPPING_PATH).read_text())

    processor = WhisperProcessor.from_pretrained(MODEL_ID)
    model = AyahClassifier(len(mapping)).to(device)
    model.load_state_dict(
        torch.load(HERE / MODEL_PATH, map_location=device, weights_only=True)
    )
    model.conv_activation = {"relu": F.relu, "gelu": F.gelu}[args.conv_activation]
    model.eval()
    print(f"Activation after the convs: {args.conv_activation}")

    top1 = topk = surah_ok = 0

    for i, path in enumerate(files, 1):
        waveform = load_audio(path)

        # Same as inference_ayah.py
        valid_length = min(1500, max(1, (len(waveform) + 319) // 320))
        features = processor(
            waveform, sampling_rate=16000, return_tensors="pt"
        ).input_features.to(device)

        with torch.inference_mode():
            logits = model(features, torch.tensor([valid_length]))
            probs = torch.softmax(logits, dim=1)[0]
            top_probs, top_ids = probs.topk(TOP_K)

        surah, ayah = (int(x) for x in re.split(r"[._]", path.stem)[:2])
        guesses = [(mapping[str(c)]["surah"], mapping[str(c)]["ayah"]) for c in top_ids.tolist()]

        correct = guesses[0] == (surah, ayah)
        top1 += correct
        topk += (surah, ayah) in guesses
        surah_ok += guesses[0][0] == surah

        print(
            f"{i:3d}  actual {surah:3d}:{ayah:<3d}  "
            f"predicted {guesses[0][0]:3d}:{guesses[0][1]:<3d}  "
            f"conf {top_probs[0].item():6.1%}  {len(waveform) / 16000:5.1f}s  "
            f"{'OK' if correct else 'WRONG'}"
        )

    n = len(files)
    print("\n===== Summary =====")
    print(f"Clips:                  {n}")
    print(f"Top-1 ayah accuracy:    {top1 / n:.1%}")
    print(f"Top-{TOP_K} ayah accuracy:    {topk / n:.1%}")
    print(f"Top-1 surah correct:    {surah_ok / n:.1%}")


if __name__ == "__main__":
    main()
