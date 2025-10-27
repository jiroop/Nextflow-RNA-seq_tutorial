#!/usr/bin/env nextflow

// Module INCLUDE statements

include { FASTQC } from "./modules/fastqc_pe.nf"
include {TRIM_GALORE } from "./modules/trim_galore_pe.nf"
include { HISAT2_ALIGN } from "./modules/hisat2_align_pe.nf"
include { HISAT2_BUILD } from "./modules/hisat2_build.nf"
include { MULTIQC } from "./modules/multiqc.nf"
 


// Pipeline parameters

// params.reads = "data/reads/ENCSR000COQ1_1.fastq.gz"
params.genome_fasta = "data/genome.fa"
params.input_csv = "data/paired-end.csv"
params.report_id = "all_paired-end"

// Primary input



workflow {

    // Create input channel

    reads_ch = Channel.fromPath(params.input_csv)
    .splitCsv(header:true)
    .map {row -> [file(row.fastq_1), file(row.fastq_2)]}

    // Call processes

    // Initial quaity control with FASTQC
    
    FASTQC(reads_ch)

    // Trim reads with Trim Galore an run FASTQC on trimmed reads

    TRIM_GALORE(reads_ch)

    // Build genome index (if necessasry)

    HISAT2_BUILD(file(params.genome_fasta))

    // Align reads with HISAT2

    HISAT2_ALIGN(TRIM_GALORE.out.trimmed_reads, HISAT2_BUILD.out.genome_index_zip)

    // Run MULTIQC to get aggregated report

    MULTIQC(
        FASTQC.out.zip.mix(     // mix will aggregate all of the following files together (but only for the last run of each process?)
        FASTQC.out.html,
        TRIM_GALORE.out.trimming_reports,
        TRIM_GALORE.out.fastqc_reports_1,
        TRIM_GALORE.out.fastqc_reports_2,
        HISAT2_ALIGN.out.hisat2_log)
        .collect(),                 // collect aggregates these reports across all runs of each process
        params.report_id)



}