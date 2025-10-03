#!/bin/bash

# Define the lists of queries and samples as arrays for robust iteration
QUERIES=(
    "/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90_23092025/P90-1_merged.fastq_flye/assembly.fasta"
    "/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90_23092025/P90-2_merged.fastq_flye/assembly.fasta"
    "/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P90_23092025/P90-6_merged.fastq_flye/assembly.fasta"
    "/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P15_23092025/P15-1_barcode11_Veli.fastq_flye/assembly.fasta"
    "/students/BILL/Analyse_2022-2025_newbasecall/Data_Assemblies/Assembly_P15_23092025/P15-6_barcode12_Veli.fastq_flye/assembly.fasta"
)

SAMPLES=(
    "P90-1"
    "P90-2"
    "P90-6"
    "P15-1"
    "P15-6"
)

# --- Main Logic ---
# Loop through the indices of the QUERIES array
# This allows us to access the corresponding element in the SAMPLES array
for (( i=0; i<${#QUERIES[@]}; i++ )); do
    # Assign the query file path and sample name for the current iteration
    query_file="${QUERIES[$i]}"
    sample_name="${SAMPLES[$i]}"
    
    # Submit the Slurm job, passing the correct query and sample name as arguments
    # It's good practice to quote variables to handle any special characters
    echo "Submitting job for sample: $sample_name"
    sbatch ./scripts/kraken.slurm "$query_file" "$sample_name"
done

echo "All jobs have been submitted."
