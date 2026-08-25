#!/bin/bash
# Read Mapping and Quantification Pipeline
# Upulika Jayaneththi — Massey University PhD

# Step 1 — Bowtie2 index
bowtie2-build sheep_final.fa sheep_index

# Step 2 — Bowtie2 mapping (unpaired)
bowtie2 -x sheep_index \
        -U mRNA_R1.fastq.gz,mRNA_R2.fastq.gz \
        -S output.sam \
        --threads 8

# Step 3 — SAMtools sort and index
samtools sort -o output_sorted.bam output.sam
samtools index output_sorted.bam

# Step 4 — featureCounts
featureCounts -a sheep_genes.gff \
              -o counts_output.txt \
              -t CDS -g ID \
              output_sorted.bam
