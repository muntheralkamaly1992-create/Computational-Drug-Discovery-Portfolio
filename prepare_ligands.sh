#!/bin/bash
mkdir -p processed_ligands
count=0

for file in *.sdf; do
    if [ -f "$file" ]; then
        cp "$file" "processed_ligands/clean_${file}"
        ((count++))
    fi
done

echo "Successfully organized $count ligand files for screening workflow."
