# Interactive Development

## Request interactive session
```bash
salloc --nodes=1 --ntasks=1 --time=01:00:00 --gres=gpu:1 --job-name interactive
```

## Check if we have GPU
```bash
srun nvidia-smi
```

## Run a python example
```bash
srun python -c "import torch; print(f'PyTorch found {torch.cuda.device_count()} GPUs.'); print(f'Current device name: {torch.cuda.get_device_name(0)}') "
```

## To exit:
```bash
exit
```

