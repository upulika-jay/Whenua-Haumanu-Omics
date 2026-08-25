#!/bin/bash
# Quality Control Pipeline
# Upulika Jayaneththi — Massey University PhD
# Whenua Haumanu Metatranscriptomics Pipeline

# Step 1 — FastQC
fastqc input_R1.fastq.gz input_R2.fastq.gz -o qc_output/

# Step 2 — fastp trimming
fastp -i input_R1.fastq.gz -I input_R2.fastq.gz \
      -o trimmed_R1.fastq.gz -O trimmed_R2.fastq.gz \
      -j fastp_report.json -h fastp_report.html

# Step 3 — SortMeRNA rRNA removal
sortmerna --ref /path/to/sortmerna/db \
          --reads trimmed_R1.fastq.gz \
          --reads trimmed_R2.fastq.gz \
          --aligned rRNA_reads \
          --other mRNA_reads \
          --paired-in --out2
