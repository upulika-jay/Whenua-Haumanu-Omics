#!/usr/bin/env python3
"""
Extract specific contigs from MEGAHIT assembly
Upulika Jayaneththi — Massey University PhD
Whenua Haumanu Metatranscriptomics Pipeline
"""

import sys

def extract_contigs(ids_file, assembly_file, output_file):
    """Extract contigs by ID from assembly fasta file"""
    
    # Read contig IDs
    with open(ids_file) as f:
        ids = set(line.strip() for line in f if line.strip())
    print(f"Looking for {len(ids)} contigs")
    
    # Extract sequences
    found = 0
    write = False
    with open(assembly_file) as f, open(output_file, 'w') as out:
        for line in f:
            if line.startswith('>'):
                contig_id = line.split()[0][1:]
                write = contig_id in ids
                if write:
                    found += 1
            if write:
                out.write(line)
    
    print(f"Found {found} contigs")
    return found

if __name__ == "__main__":
    if len(sys.argv) != 4:
        print("Usage: python extract_contigs.py ids.txt assembly.fa output.fa")
        sys.exit(1)
    
    extract_contigs(sys.argv[1], sys.argv[2], sys.argv[3])
