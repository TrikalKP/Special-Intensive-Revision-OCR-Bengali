#!/bin/bash
# -----------------------------------------------------------------------------
# Script 2: Batch Processing of PDF files using OCRmyPDF
#
# This script will find all *.pdf files in the current directory, run OCR
# on them using English and Bengali languages, and save the searchable
# output files in a new folder named 'searchable_pdfs' with an 'ocr_' prefix.
# -----------------------------------------------------------------------------

OUTPUT_DIR="searchable_pdfs"
LANGUAGE_PACKS="eng+ben"

# 1. Create the output directory if it doesn't exist
mkdir -p "$OUTPUT_DIR"
echo "Output directory created: $OUTPUT_DIR"

# 2. Check if any PDF files exist in the current directory
shopt -s nullglob # Ensures the loop doesn't run if no PDFs are found
pdf_count=$(ls -1 *.pdf 2>/dev/null | wc -l)

if [ "$pdf_count" -eq 0 ]; then
    echo "No PDF files found in the current directory (*.pdf). Nothing to process."
    exit 0
fi

echo "Found $pdf_count PDF file(s). Starting OCR process..."

# 3. Loop through all PDF files and run OCRmyPDF
for input_file in *.pdf; do
    
    # Define the output file name with the "ocr_" prefix inside the output directory
    output_file="${OUTPUT_DIR}/ocr_${input_file}"

    echo ""
    echo "--- Processing: $input_file"

    # Run ocrmypdf
    # -l: specifies the language packs to use (English and Bengali)
    # --skip-text: tells ocrmypdf not to process pages that already have a text layer
    ocrmypdf -l "$LANGUAGE_PACKS" "$input_file" "$output_file" --force    
    if [ $? -eq 0 ]; then
        echo "SUCCESS: Searchable PDF created at $output_file"
    else
        echo "FAILURE: An error occurred while processing $input_file."
    fi

done

echo ""
echo "--- Batch OCR processing finished. Check the searchable files in the $OUTPUT_DIR folder. ---"
