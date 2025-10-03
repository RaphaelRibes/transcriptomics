#!/bin/bash

# --- Configuration ---

# The taxonomy ID we want to keep.
TARGET_TAXID=180230

# Create a directory for the clean files
OUTPUT_DIR="results/decontaminated_assemblies"
mkdir -p "$OUTPUT_DIR"

# Define the original assembly files and their sample names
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

echo "Starting decontamination process..."

# Loop through all samples
for (( i=0; i<${#SAMPLES[@]}; i++ )); do
    sample_name="${SAMPLES[$i]}"
    assembly_file="${QUERIES[$i]}"
    kraken_output="results/kraken2/${sample_name}.kraken.txt"
    filtered_fasta="${OUTPUT_DIR}/${sample_name}_filtered.fasta"

    echo "Processing sample: $sample_name"

    # Check if the required files exist
    if [ ! -f "$assembly_file" ]; then
        echo "  WARNING: Assembly file not found: $assembly_file"
        continue
    fi
    if [ ! -f "$kraken_output" ]; then
        echo "  WARNING: Kraken output not found: $kraken_output"
        continue
    fi

    # 💡 CORRECTED filtering command using awk
    awk -F'\t' -v taxid="$TARGET_TAXID" '$3 == taxid {print $2}' "$kraken_output" | \
    seqtk subseq "$assembly_file" - > "$filtered_fasta"

    echo "  -> Saved cleaned assembly to $filtered_fasta"
done

echo "Decontamination complete."
