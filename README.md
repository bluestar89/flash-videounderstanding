# flash-videounderstanding

Flash attention optimizations for video understanding models.

## Setup

Requires Python 3.10, CUDA 12.6+, and [uv](https://docs.astral.sh/uv/).

```bash
# Clone with submodules
git clone --recurse-submodules <repo-url>
cd flash-videounderstanding

# Create venv and install deps
uv venv --python 3.10
uv sync --extra dev
```

## Download checkpoints

```bash
# Download model checkpoints
huggingface-cli download <model-name> \
  --local-dir checkpoints/<model-name>
```

## Run inference

```bash
# Run video understanding inference
bash scripts/run_inference.sh --input <video_path> --output outputs/
```

Output results are saved to `outputs/`.

## Project structure

```
flash-videounderstanding/
├── 3rdparty/                  # git submodules for dependencies
├── flash_videounderstanding/  # main package code
├── assets/                    # sample videos and images
├── checkpoints/               # model weights (not committed)
├── docs/                      # documentation and research notes
├── outputs/                   # generated outputs (not committed)
├── scripts/                   # inference and utility scripts
│   ├── run_inference.sh       # inference runner
│   └── inference.py           # inference script
├── Dockerfile
└── pyproject.toml
```