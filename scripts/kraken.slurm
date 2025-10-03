#!/bin/sh
#SBATCH --partition=sdt
#SBATCH --error=logs/%x-%j.err
#SBATCH --output=logs/%x-%j.out
#SBATCH --mem=5G
#SBATCH --cpus-per-task=5
#SBATCH --job-name=kraken

pixi run run_kraken $1 $2
