#!/bin/bash
# KrakenTools Alpha and Beta Diversity Analysis
# Upulika Jayaneththi — Massey University PhD
# Whenua Haumanu — Soil DNA Microbiome Analysis
# Tool: KrakenTools (alpha_diversity.py, beta_diversity.py)

# ============================================================
# USAGE: bash 07_KrakenTools_diversity.sh
# ============================================================

# Set paths
BRACKEN_DIR="/path/to/bracken_output"  # Bracken output files
OUTPUT_DIR="/path/to/diversity_output"
mkdir -p $OUTPUT_DIR

# ============================================================
# Alpha Diversity — Shannon index per sample
# ============================================================
echo "=== Calculating Alpha Diversity ==="
for bracken_file in $BRACKEN_DIR/br_*.tsv; do
    sample_name=$(basename $bracken_file .tsv)
    echo "Alpha diversity: $sample_name"

    alpha_diversity.py \
        -f $bracken_file \
        > $OUTPUT_DIR/${sample_name}_alpha.txt

    echo "Shannon diversity saved for: $sample_name"
done

# ============================================================
# Beta Diversity — Bray-Curtis between samples
# ============================================================
echo "=== Calculating Beta Diversity ==="

# Get all bracken files
BRACKEN_FILES=$(ls $BRACKEN_DIR/br_*.tsv | tr '\n' ' ')

# Run beta diversity
beta_diversity.py \
    -i $BRACKEN_FILES \
    --type bracken \
    --cols COLS \
    > $OUTPUT_DIR/beta_diversity_matrix.txt

echo "Beta diversity matrix saved!"
echo "All diversity analyses complete!"
