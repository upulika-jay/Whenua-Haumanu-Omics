#!/bin/bash
# Assembly and Gene Prediction Pipeline
# Upulika Jayaneththi — Massey University PhD

# Step 1 — MEGAHIT assembly (treatment-wise)
megahit -1 mRNA_R1.fastq.gz -2 mRNA_R2.fastq.gz \
        -o megahit_output/ \
        --min-contig-len 200

# Step 2 — Rename contigs with treatment prefix
sed 's/>k/>TreatA_k/g' megahit_output/final.contigs.fa > TreatA_renamed.fa

# Step 3 — Prodigal gene prediction
prodigal -i TreatA_renamed.fa \
         -o TreatA_genes.gff \
         -a TreatA_proteins.faa \
         -d TreatA_genes.fna \
         -p meta -f gff
