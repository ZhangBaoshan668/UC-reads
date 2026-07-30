#!/bin/bash
set -e

echo "=========================================="
echo "Starting post-processing steps"
echo "=========================================="

echo "=========================================="
echo "Recalculating RPKM"
echo "=========================================="
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/ureC_PREW15S.result.txt ]; then
    echo "Recalculating RPKM for PREW15S - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/PREW15S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/ureC_PREW15S.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/cynS_PREW15S.result.txt ]; then
    echo "Recalculating RPKM for PREW15S - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/PREW15S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S/cynS_PREW15S.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW15S cynS
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/ureC_PREW4S.result.txt ]; then
    echo "Recalculating RPKM for PREW4S - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/PREW4S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/ureC_PREW4S.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/cynS_PREW4S.result.txt ]; then
    echo "Recalculating RPKM for PREW4S - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/PREW4S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S/cynS_PREW4S.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW4S cynS
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/ureC_PREW20B.result.txt ]; then
    echo "Recalculating RPKM for PREW20B - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/PREW20B_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/ureC_PREW20B.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/cynS_PREW20B.result.txt ]; then
    echo "Recalculating RPKM for PREW20B - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/PREW20B_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B/cynS_PREW20B.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW20B cynS
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/ureC_PREW14S.result.txt ]; then
    echo "Recalculating RPKM for PREW14S - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/PREW14S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/ureC_PREW14S.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/cynS_PREW14S.result.txt ]; then
    echo "Recalculating RPKM for PREW14S - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/PREW14S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S/cynS_PREW14S.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW14S cynS
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.result.txt ]; then
    echo "Recalculating RPKM for PREW10S - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.result.txt ]; then
    echo "Recalculating RPKM for PREW10S - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S cynS
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/ureC_PREW9S.result.txt ]; then
    echo "Recalculating RPKM for PREW9S - ureC"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/PREW9S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/ureC_PREW9S.result.txt 1714 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S ureC
fi
if [ -f /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/cynS_PREW9S.result.txt ]; then
    echo "Recalculating RPKM for PREW9S - cynS"
    python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_rpkm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/PREW9S_total_reads.txt /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S/cynS_PREW9S.result.txt 454 /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW9S cynS
fi

echo "Post-processing completed"
