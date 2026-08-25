#!/bin/bash
# KofamScan Functional Annotation Pipeline
# Upulika Jayaneththi — Massey University PhD

# Run KofamScan
exec_annotation -o kofam_output.txt \
                -p /path/to/profiles \
                -k /path/to/ko_list \
                --cpu 8 \
                TreatA_proteins.faa

# Filter significant hits only
grep "^*" kofam_output.txt > kofam_significant.txt
