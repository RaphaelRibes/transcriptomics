#!/bin/bash

# --- Usage ---
# This script concatenates and renames FASTA files based on an input list.
# It requires exactly two arguments:
# 1. Assembly type: 'raw' or 'ragtag'
# 2. Mode: 'full' (with full ref), 'trunc' (with truncated ref), or 'noref' (no ref)
#
# Example: ./scripts/concatenate.sh ragtag full
# Example: ./scripts/concatenate.sh raw noref

# --- Initial Check ---
if [ "$#" -ne 2 ]; then
    echo "❌ Error: Invalid number of arguments."
    echo "Usage: $0 <raw|ragtag> <full|trunc|noref>"
    exit 1
fi

# --- Configuration ---
TYPE=$1
MODE=$2      # This is now 'full', 'trunc', or 'noref'
BASE_DIR="/students/HAM2BIF/raphael.ribes/transcriptomique"
INPUT_LIST_BASE=""
PROCESS_COMMAND=""

# --- Validation and Logic Setup ---
if [[ "$TYPE" != "raw" && "$TYPE" != "ragtag" ]]; then
    echo "❌ Error: First argument must be 'raw' or 'ragtag'."
    exit 1
fi

case "$MODE" in
    "full")
        echo "✅ Mode: Processing samples and the FULL reference."
        INPUT_LIST_BASE="full"
        PROCESS_COMMAND="cat"  # Process the entire file
        ;;
    "trunc")
        echo "✅ Mode: Processing samples and the TRUNCATED reference."
        INPUT_LIST_BASE="trunc"
        PROCESS_COMMAND="cat"  # Process the entire file
        ;;
    "noref")
        echo "✅ Mode: Processing SAMPLES ONLY (no reference)."
        # Since we're skipping the last line, we can use either 'full' or 'trunc' as a base.
        # We'll consistently use 'full' to get the list of sample files.
        INPUT_LIST_BASE="full"
        PROCESS_COMMAND="head -n -1" # Process all lines EXCEPT the last one
        ;;
    *)
        echo "❌ Error: Second argument must be 'full', 'trunc', or 'noref'."
        echo "Usage: $0 <raw|ragtag> <full|trunc|noref>"
        exit 1
        ;;
esac

# --- File Path Construction ---
INPUT_LIST_FILE="${BASE_DIR}/seqfiles/${INPUT_LIST_BASE}_${TYPE}.seq"
OUTPUT_FILE="${BASE_DIR}/data/P90-P15_${TYPE}_${MODE}_renamed.fasta"

if [[ ! -f "$INPUT_LIST_FILE" ]]; then
    echo "❌ Error: Input list file not found: $INPUT_LIST_FILE"
    echo "This can happen if you run the 'noref' mode and the corresponding 'full' list is missing."
    exit 1
fi

# --- Script Logic ---
echo "➡️ Input List:  ${INPUT_LIST_FILE}"
echo "⬅️ Output File: ${OUTPUT_FILE}"
echo "---"

# Ensure the output file is empty before starting
> "$OUTPUT_FILE"

# Pipe the file content (either full or partial, based on $PROCESS_COMMAND) into the loop
$PROCESS_COMMAND "$INPUT_LIST_FILE" | while read -r sample_name file_path; do
    # Skip empty lines
    if [[ -z "$sample_name" ]]; then
        continue
    fi

    if [[ -f "$file_path" ]]; then
        echo "Processing sample '$sample_name' -> $(basename $OUTPUT_FILE)"
        # Use awk to prepend the sample name to each FASTA header and append
        awk -v prefix="${sample_name}_" '/^>/ {sub(/^>/, ">"prefix); print} !/^>/ {print}' "$file_path" >> "$OUTPUT_FILE"
    else
        echo "⚠️ Warning: File not found for sample '$sample_name': $file_path"
    fi
done

echo -e "\n🚀 Process complete."
