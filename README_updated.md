# Whenua-Haumanu-Omics
## Soil Microbiome and Metatranscriptomics Analysis Pipeline
### Whenua Haumanu Research Programme — Massey University, New Zealand


## Repository Structure

```
├── Bash_scripts/                    # Bioinformatics pipeline scripts
│   ├── 01_QC_pipeline.sh           # Quality control
│   ├── 02_Assembly_pipeline.sh     # Assembly and gene prediction
│   ├── 03_Mapping_pipeline.sh      # Read mapping and quantification
│   ├── 04_KofamScan_pipeline.sh    # Functional annotation
│   ├── 05_Kraken2_classification.sh # Taxonomic classification
│   ├── 06_Bracken_abundance.sh     # Abundance estimation
│   └── 07_KrakenTools_diversity.sh # Alpha and beta diversity
├── R_scripts/                       # R scripts for analysis and figures
├── Python_scripts/                  # Python utility scripts
│   └── extract_contigs.py          # Contig sequence extraction
├── data_example/                    # Example input data formats
├── Pipeline_overview.md             # Step by step pipeline guide
└── Software_versions.md             # All tool versions used
```

---

## Databases Used

### 1. 16S rRNA Kraken2 Database (DNA microbiome analysis)
Used for taxonomic classification of soil DNA reads (bacteria, fungi, PPA)

**Download from:**
> https://benlangmead.github.io/aws-indexes/k2

**Standard 16S database:**
```bash
# Download 16S Kraken2 database
wget https://genome-idx.s3.amazonaws.com/kraken/16S_Greengenes_k2db_20220926.tar.gz
tar -xzf 16S_Greengenes_k2db_20220926.tar.gz
```

**Or build custom database:**
```bash
# Build from SILVA 138
kraken2-build --special silva --db silva_db --threads 8
```

---

### 2. KOfam Database (Functional annotation)
Used for KEGG Orthology annotation of predicted ORFs

**Download from:**
> https://www.genome.jp/ftp/db/kofam/

```bash
# Download KOfam profiles and KO list
wget https://www.genome.jp/ftp/db/kofam/profiles.tar.gz
wget https://www.genome.jp/ftp/db/kofam/ko_list.gz

# Extract
tar -xzf profiles.tar.gz
gunzip ko_list.gz
```

---

### 3. NCBI nr Database (Kaiju taxonomic classification — optional)
Used for protein-level taxonomic classification of metatranscriptomic contigs

**Download using Kaiju:**
```bash
# Install Kaiju
conda install -c bioconda kaiju

# Download nr database (~80GB)
mkdir kaiju_db && cd kaiju_db
kaiju-makedb -s nr -t 8
```

**Download from:**
> https://ftp.ncbi.nlm.nih.gov/blast/db/FASTA/nr.gz

---

## Analysis Pipeline Overview

### DNA Microbiome Analysis (Kraken2/Bracken)
```
Raw reads → FastQC → fastp → Kraken2 → Bracken → KrakenTools
```

### Metatranscriptomics Pipeline
```
Raw reads → FastQC → fastp → SortMeRNA → MEGAHIT → Prodigal
         → Bowtie2 → featureCounts → DESeq2 → KofamScan
```

---

## Software Versions

| Tool | Version | Citation |
|------|---------|---------|
| FastQC | v0.12.1 | Andrews 2010 |
| fastp | v0.23.4 | Chen et al. 2018 |
| SortMeRNA | v4.3.6 | Kopylova et al. 2012 |
| MEGAHIT | v1.2.9 | Li et al. 2015 |
| Prodigal | v2.6.3 | Hyatt et al. 2010 |
| Bowtie2 | v2.5.5 | Langmead and Salzberg 2012 |
| SAMtools | v1.18 | Danecek et al. 2021 |
| featureCounts | v2.1.1 | Liao et al. 2014 |
| KofamScan | v1.3.0 | Aramaki et al. 2020 |
| Kraken2 | v2.1.4 | Wood et al. 2019 |
| Bracken | v2.8 | Lu et al. 2017 |
| KrakenTools | v1.2 | Lu et al. 2022 |
| R | v4.3.1 | R Core Team 2023 |
| DESeq2 | v1.42.0 | Love et al. 2014 |
| vegan | v2.6 | Oksanen et al. 2022 |
| ggplot2 | v3.4.0 | Wickham 2016 |
| pheatmap | v1.0.12 | Kolde 2019 |

---

## R Package Installation

```r
# Install Bioconductor packages
if (!require("BiocManager")) install.packages("BiocManager")
BiocManager::install("DESeq2")

# Install CRAN packages
install.packages(c("ggplot2", "vegan", "pheatmap",
                   "gridExtra", "RColorBrewer",
                   "multcompView", "viridis"))
```

---


---

## Citation
If you use these scripts please cite:

> Jayaneththi U, Sneddon NW, Fermin LM, Burkitt LL, Jeyakumar P, Anderson CWN, Donaghy DJ (2027) Metatranscriptomics reveals soil-type and pasture diversity effects on active microbial functional gene expression in New Zealand pastoral soils. [Journal name].

---

## Contact
**Upulika Jayaneththi**
School of Agriculture and Environment
Massey University, Palmerston North, New Zealand

---

## Acknowledgements
This research is part of the Whenua Haumanu programme funded by the New Zealand Ministry for Primary Industries (MPI). The authors acknowledge the contribution of the participating farm families and Massey University field staff.

## License
This project is licensed under the MIT License — see the LICENSE file for details.
