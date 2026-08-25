#!/bin/bash
# Kraken2 Taxonomic Classification Pipeline
# Upulika Jayaneththi — Massey University PhD
# Whenua Haumanu — Soil DNA Microbiome Analysis
# Database: 16S rRNA database

# ============================================================
# USAGE: bash 05_Kraken2_classification.sh
# ============================================================

# Set paths
DB="/path/to/16s"          # 16S Kraken2 database
INPUT_DIR="/path/to/reads" # Input directory with trimmed reads
OUTPUT_DIR="/path/to/kraken_output"
mkdir -p $OUTPUT_DIR

# ============================================================
# Run Kraken2 for each sample
# ============================================================
for sample in $INPUT_DIR/*.fastq.gz; do
    sample_name=$(basename $sample .fastq.gz)
    echo "Processing: $sample_name"

    kraken2 --db $DB \
            --output $OUTPUT_DIR/${sample_name}.kraken \
            --report $OUTPUT_DIR/${sample_name}.kreport \
            --threads 8 \
            $sample

    echo "Done: $sample_name"
done

echo "All samples classified!"
