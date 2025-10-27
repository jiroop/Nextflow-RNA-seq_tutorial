# Nextflow RNA-seq Pipeline

A Nextflow implementation of a bulk RNA-seq processing workflow based on the Babraham Institute method.

## Overview

This pipeline processes bulk RNA-seq data through the following steps:

1. **Quality Control** - Initial QC with FastQC
2. **Adapter Trimming** - Trim adapters and post-trim QC with Trim Galore
3. **Genome Indexing** - Build HISAT2 genome index (if needed)
4. **Read Alignment** - Align reads to reference genome with HISAT2
5. **Report Aggregation** - Generate comprehensive QC report with MultiQC

## Pipelines

- `rnaseq.nf` - Single-end reads pipeline
- `rnaseq_pe.nf` - Paired-end reads pipeline

## Usage
```bash
nextflow run rnaseq_pe.nf
```

### Parameters

- `params.genome_fasta` - Reference genome FASTA file (default: `data/genome.fa`)
- `params.input_csv` - CSV file with paired-end read paths (default: `data/paired-end.csv`)
- `params.report_id` - MultiQC report identifier (default: `all_paired-end`)

## Data Files

**Note:** Reference genome files (`.fa`) and sequencing reads (`.fastq.gz`) are not included in this repository due to size constraints. Place your data files in the `data/` directory before running.

## Modules

All process definitions are modularized in `modules/`:
- `fastqc_pe.nf` - FastQC quality control
- `trim_galore_pe.nf` - Adapter trimming
- `hisat2_build.nf` - Genome index generation
- `hisat2_align_pe.nf` - Read alignment
- `multiqc.nf` - Report aggregation

## Results

Output files are published to `results/` with subdirectories for each process step.