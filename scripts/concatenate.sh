#!/bin/bash

# --- Configuration ---
RAGTAG_OUTPUT_FILE="/students/HAM2BIF/raphael.ribes/transcriptomique/data/P90-P15_ragtag_renamed.fasta"
RAW_OUTPUT_FILE="/students/HAM2BIF/raphael.ribes/transcriptomique/data/P90-P15_raw_renamed.fasta"
RAGTAG_LIST_FILE="/students/HAM2BIF/raphael.ribes/transcriptomique/seqfiles/full_ragtag.seq"

# --- Script Logic ---

# 1. Read the command-line argument to determine the mode.
MODE=$1 # $1 is the first argument, e.g., "raw" or "ragtag"

# 2. Validate the mode and prepare the output files.
case "$MODE" in
    "raw")
        echo "✅ Mode: RAW files only."
        > "$RAW_OUTPUT_FILE"
        ;;
    "ragtag")
        echo "✅ Mode: RAGTAG files only."
        > "$RAGTAG_OUTPUT_FILE"
        ;;
    "") # Handles when no argument is given
        echo "✅ Mode: Processing BOTH raw and ragtag files."
        > "$RAW_OUTPUT_FILE"
        > "$RAGTAG_OUTPUT_FILE"
        ;;
    *) # Handles any other invalid argument
        echo "❌ Error: Invalid argument '$MODE'."
        echo "Usage: $0 [raw|ragtag]"
        exit 1
        ;;
esac

# --- RAGTAG Processing ---
# This block runs only if the mode is "ragtag" or "both" (empty).
if [[ "$MODE" == "ragtag" || -z "$MODE" ]]; then
    echo -e "\n--- Processing RAGTAG Files (skipping last line of input list) ---"
    if [[ ! -f "$RAGTAG_LIST_FILE" ]]; then
        echo "⚠️ Warning: Ragtag list file not found at $RAGTAG_LIST_FILE"
    else
        # Use `head -n -1` to pipe the file content, minus the last line, into the loop.
        head -n -1 "$RAGTAG_LIST_FILE" | while read -r sample_name file_path; do
            if [[ -n "$sample_name" && -f "$file_path" ]]; then
                echo "Processing sample '$sample_name' -> $RAGTAG_OUTPUT_FILE"
                awk -v prefix="${sample_name}_" '/^>/ {sub(/^>/, ">"prefix); print} !/^>/ {print}' "$file_path" >> "$RAGTAG_OUTPUT_FILE"
            elif [[ -n "$sample_name" ]]; then
                echo "⚠️ Warning: File not found for ragtag sample '$sample_name': $file_path"
            fi
        done
    fi
fi


# --- RAW Processing ---
# This block runs only if the mode is "raw" or "both" (empty).
if [[ "$MODE" == "raw" || -z "$MODE" ]]; then
    echo -e "\n--- Processing RAW Files ---"
    
    # The original, hardcoded list of all raw input files
    FILES="/students/HAM2BIF/raphael.ribes/transcriptomique/results/decontaminated_assemblies/P15-1_filtered.fasta
/students/HAM2BIF/raphael.ribes/transcriptomique/results/decontaminated_assemblies/P15-6_filtered.fasta
/students/HAM2BIF/raphael.ribes/transcriptomique/results/decontaminated_assemblies/P90-1_filtered.fasta
/students/HAM2BIF/raphael.ribes/transcriptomique/results/decontaminated_assemblies/P90-2_filtered.fasta
/students/HAM2BIF/raphael.ribes/transcriptomique/results/decontaminated_assemblies/P90-6_filtered.fasta"

    for file in $FILES; do
        if [[ -f "$file" ]]; then
            # Extract the sample name (e.g., P90-1) from the file path
            sample=$(basename "$file" | sed 's/_filtered.fasta//')
            echo "Processing sample '$sample' -> $RAW_OUTPUT_FILE"
            
            # Use awk to prepend the sample name and append to the raw output file
            awk -v prefix="${sample}_" '/^>/ {sub(/^>/, ">"prefix); print} !/^>/ {print}' "$file" >> "$RAW_OUTPUT_FILE"
        else
            echo "⚠️ Warning: File not found for raw sample: $file"
        fi
    done
fi

echo -e "\n🚀 Process complete."
