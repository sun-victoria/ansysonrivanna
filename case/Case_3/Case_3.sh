#!/bin/sh
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=35
#SBATCH --ntasks=35
#SBATCH --time=05:00:00
#SBATCH --account=xinfeng_gao
#SBATCH --partition=standard
#SBATCH -o outjob.out
#SBATCH -e errjob.err

module load gcc openmpi
module load ansys/2024r2

cd "/scratch/kqa5se/case/Case_3"
fluent 3ddp -i Case_3.jou -g -t $SLURM_NTASKS -cflush
