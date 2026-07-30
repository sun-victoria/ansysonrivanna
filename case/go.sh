#!/bin/bash


# Loop through all case directories
for dir in Case_*; do
    if [[ -d "$dir" ]]; then
        cd "$dir"

        slurm_file=$(ls *.sh 2>/dev/null | head -n1)

        if [[ -n "$slurm_file" ]]; then
            echo "Submitting $slurm_file in $dir"
            sbatch "$slurm_file"
        else
            echo "No .slurm file found in $dir, skipping."
        fi

        cd ..
    fi
done
