# Metatranscriptomics Pipeline Overview
## Whenua Haumanu Research Programme — Massey University

## Prerequisites

### Conda Environments
```bash
# Create environments
conda create -n qc_env -c bioconda fastqc fastp sortmerna
conda create -n assembly_env -c bioconda megahit prodigal
conda create -n mapping_env -c bioconda bowtie2 samtools subread
conda create -n kofam_env -c bioconda kofamscan
conda create -n r_env -c conda-forge r-base=4.3.1
```

### Hardware Requirements
- Minimum RAM: 64GB recommended
- Storage: 2TB recommended
- CPU: 8+ cores recommended

## Pipeline Steps

### Step 1 — Quality Control
```bash
conda activate qc_env
bash Bash_scripts/01_QC_pipeline.sh
```
Output: Trimmed mRNA reads (rRNA removed)

### Step 2 — Assembly and Gene Prediction
```bash
conda activate assembly_env
bash Bash_scripts/02_Assembly_pipeline.sh
```
Output: Treatment co-assemblies + predicted ORFs

### Step 3 — Read Mapping and Quantification
```bash
conda activate mapping_env
bash Bash_scripts/03_Mapping_pipeline.sh
```
Output: Count matrices per treatment

### Step 4 — Functional Annotation
```bash
conda activate kofam_env
bash Bash_scripts/04_KofamScan_pipeline.sh
```
Output: KO-annotated gene lists

### Step 5 — Statistical Analysis and Visualisation (R)
```bash
conda activate r_env
Rscript R_scripts/sheep_metatranscriptomics_complete.R
```
Output: All figures and statistical results

## R Package Installation
```r
if (!require("BiocManager")) install.packages("BiocManager")
BiocManager::install("DESeq2")
install.packages(c("ggplot2", "vegan", "pheatmap",
                   "gridExtra", "RColorBrewer",
                   "multcompView", "viridis"))
```

## Output Files
- DESeq2 objects: deseq2_sheep_dds.rds, deseq2_dairy_soil_dds.rds
- Figures: thesis_graphs/sheep/ and thesis_graphs/dairy/
- Statistical results: results/ folder
