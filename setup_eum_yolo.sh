#!/usr/bin/env bash

set -e

source "$(conda info --base)/etc/profile.d/conda.sh"

conda create -n eum-yolo python=3.11 -y

conda activate eum-yolo

python -m pip install --upgrade pip
python -m pip install ultralytics
python -m pip install numpy pillow matplotlib opencv-python-headless
python -m pip install ipykernel
python -m pip install --upgrade ultralytics torch torchvision

python -m ipykernel install --user --name eum-yolo --display-name "Python (eum-yolo)"

echo "eum-yolo environment created and kernel registered"
