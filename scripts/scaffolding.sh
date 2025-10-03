#!/bin/bash

# --- Configuration ---
# Define the directories for assemblies, references, and output
ASSEMBLY_DIR="results/decontaminated_assemblies"
REF_DIR="ref"
OUTPUT_BASE_DIR="results/ragtag_scaffolding"

# Define the reference genomes to use
REFERENCES=(
    "$REF_DIR/KHV-U_trunc.fasta"
)

# --- Main Script ---
# Create the main output directory if it doesn't exist
mkdir -p "$OUTPUT_BASE_DIR"

# Loop over each assembly file
for assembly_file in "$ASSEMBLY_DIR"/*_filtered.fasta; do
    
    # Loop over each reference file
    for ref_file in "${REFERENCES[@]}"; do
        
        # Get clean base names for creating a unique output directory
        assembly_name=$(basename "$assembly_file" .fasta)
        ref_name=$(basename "$ref_file" .fasta)
        
        # Define a specific output directory for this run
        output_dir="$OUTPUT_BASE_DIR/${assembly_name}_vs_${ref_name}"
        
        echo "--------------------------------------------------------"
        echo ">>> Scaffolding: $assembly_name"
        echo ">>> With Reference: $ref_name"
        echo ">>> Outputting to: $output_dir"
        echo "--------------------------------------------------------"
        
        # Run the ragtag command
        pixi run ragtag.py scaffold \
            -o "$output_dir" \
            "$ref_file" \
            "$assembly_file"
        
        echo ">>> Done."
        echo
        
    done
done

echo "All scaffolding jobs are complete."
