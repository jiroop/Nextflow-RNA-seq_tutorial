#!/usr/bin/env nextflow

process HISAT2_BUILD {

    container "community.wave.seqera.io/library/hisat2_samtools:5e49f68a37dc010e"
    publishDir "results/genome_index", mode: "symlink"

    input:
    path genome_fasta

    output:
    path "genome_index.tar.gz", emit: genome_index_zip


    script:

    """
    hisat2-build ${genome_fasta} genome_index
    tar -czvf genome_index.tar.gz genome_index.*
    """
}