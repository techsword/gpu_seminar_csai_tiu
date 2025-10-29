#!/bin/bash
#SBATCH --job-name=hello-test
#SBATCH --output=output_%j.log
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=00:01:00

echo "Hello from SLURM on node: $(hostname)"
sleep 10
echo "Job completed!"