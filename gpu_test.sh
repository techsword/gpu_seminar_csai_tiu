#!/bin/bash

#SBATCH --job-name=gpu-check
#SBATCH --output=gpu_output_%j.log
#SBATCH --time=00:05:00
#SBATCH --partition=GPU
#SBATCH --gres=gpu:1
##SBATCH --gres=gpu:A40:1 # You can also request specific GPU model if needed

# Activate environment (if using conda/venv)
# source /path/to/your/env/activate
source .venv/bin/activate

uv pip install torch  --torch-backend=cu118

# 1. Check GPU visibility via NVIDIA tools
nvidia-smi

# 2. Check GPU visibility via Python (requires PyTorch/TensorFlow to be installed)
srun python -c "import torch; print(f'PyTorch found {torch.cuda.device_count()} GPUs.'); print(f'Current device name: {torch.cuda.get_device_name(0)}') "
