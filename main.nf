include { VIRGO } from './workflows/virgo'

params {
    // Required: no default, so Nextflow stops if one is missing
    submission_name: String
    config: String
    metadata: String
    fasta: String

    outdir: String = 'results'
    organism: String = 'OTHER'

    // Containers
    seqsender_image: String = 'ghcr.io/cdcgov/seqsender:v1.3.91'
    vadr_image: String = 'staphb/vadr:1.6.4-mev'
    table2asn_image: String = 'staphb/ncbi-table2asn@sha256:7c5de51a71304dae0f88868cd7afa7a97b4b8065fc910b26328d405df44468ea'

    // VADR
    vadr_mkey: String = 'mev'
    vadr_models: String = '/data/vadr-1.7/vadr-models-mev/mev'
    vadr_indefclass: String = '0.01'

    // SeqSender behavior
    submit_biosample: Boolean = false   // true only for real BioSample submissions
    dry_run: Boolean = true             // true = test mode, no real accessions

    // Polling (only used when submit_biosample && !dry_run)
    poll_interval: Integer = 300        // seconds between status checks
    poll_max_minutes: Integer = 240
    poll_require_all_biosample_accessions: Boolean = true
}

workflow {
    VIRGO()
}