#!/bin/bash
echo "Starting to merge all sample results"

echo "Merging ureC results"
mkdir -p /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/merge.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq ureC
echo "Merging cynS results"
mkdir -p /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/merge.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq cynS
echo "Merge completed"
