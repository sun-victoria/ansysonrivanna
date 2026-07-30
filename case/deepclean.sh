#!/bin/bash
# ==============================================
# Deep clean script for Fluent AOA sweep cases
# Deletes unwanted output files from each case directory
# ==============================================

# Root directory (defaults to current working directory)
ROOT_DIR=${1:-$(pwd)}

echo "Starting deep clean in: $ROOT_DIR"
echo "--------------------------------------------------"

# File name patterns to delete
PATTERNS=(
    "clean*"
    "drag*"
    "fluent*"
    "heat*"
    "lift*"
    "pitch*"
    "roll*"
    "yaw*"
    "out*"
    "err*"
)

# Loop through all case_* directories and the root if needed
for dir in "$ROOT_DIR" "$ROOT_DIR"/case_*; do
    if [[ -d "$dir" ]]; then
        echo "Cleaning directory: $dir"
        cd "$dir" || continue

        # Recursively find and remove matching files
        for pattern in "${PATTERNS[@]}"; do
            find . -type f -name "$pattern" -exec rm -f {} +
        done

        cd "$ROOT_DIR" || exit
    fi
done

echo "--------------------------------------------------"
echo "Deep clean complete."

