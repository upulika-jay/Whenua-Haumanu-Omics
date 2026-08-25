#!/bin/bash
# Bracken Abundance Estimation Pipeline
# Upulika Jayaneththi — Massey University PhD
# Whenua Haumanu — Soil DNA Microbiome Analysis

# ============================================================
# USAGE: bash 06_Bracken_abundance.sh
# ============================================================

# Set paths
DB="/path/to/16s"                    # 16S Kraken2 database
KRAKEN_DIR="/path/to/kraken_output"  # Kraken2 report files
OUTPUT_DIR="/path/to/bracken_output"
mkdir -p $OUTPUT_DIR

# Parameters
READ_LEN=250    # Read length
THRESHOLD=5     # Minimum reads threshold (as used in study)

# ============================================================
# Run Bracken at Species level for each sample
# ============================================================
echo "=== Running Bracken at Species level ==="
for report in $KRAKEN_DIR/*.kreport; do
    sample_name=$(basename $report .kreport)
    echo "Processing species level: $sample_name"

    bracken -d $DB \
            -i $report \
            -o $OUTPUT_DIR/br_${sample_name}.tsv \
            -w $OUTPUT_DIR/br_${sample_name}.breport \
            -l S \
            -r $READ_LEN \
            -t $THRESHOLD

    echo "Done species: $sample_name"
done

# ============================================================
# Run Bracken at Genus level for each sample
# ============================================================
echo "=== Running Bracken at Genus level ==="
for report in $KRAKEN_DIR/*.kreport; do
    sample_name=$(basename $report .kreport)
    echo "Processing genus level: $sample_name"

    bracken -d $DB \
            -i $report \
            -o $OUTPUT_DIR/br_genus_${sample_name}.tsv \
            -w $OUTPUT_DIR/br_genus_${sample_name}.breport \
            -l G \
            -r $READ_LEN \
            -t $THRESHOLD

    echo "Done genus: $sample_name"
done

echo "All Bracken runs complete!"
