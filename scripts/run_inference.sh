#!/bin/bash
# Run inference script for video understanding

set -e

python scripts/inference.py "$@"
