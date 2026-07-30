#!/bin/bash
echo "Starting diversity analysis"

echo "Processing ureC diversity analysis"
mkdir -p /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/beta /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/network /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/taxonomy
/project/wujp/zbs/DON_pipline/final_pipeline/software/Rscript /project/wujp/zbs/DON_pipline/final_pipeline/sub/otutab_rare.R --input /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_otutab.txt --normalize /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.txt --output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_alpha_div.txt
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -otutab_stats /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.stat
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -alpha_div_rare /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_alpha_rare.txt -method without_replacement
sed -i "s/-/\t0.0/g" /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_alpha_rare.txt
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -beta_div /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.txt -filename_prefix /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/beta/
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -otutab_counts2freqs /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/alpha/ureC_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_otutab_freqs.txt

echo "Processing cynS diversity analysis"
mkdir -p /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/beta /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/network /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/taxonomy
/project/wujp/zbs/DON_pipline/final_pipeline/software/Rscript /project/wujp/zbs/DON_pipline/final_pipeline/sub/otutab_rare.R --input /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_otutab.txt --normalize /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.txt --output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_alpha_div.txt
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -otutab_stats /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.stat
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -alpha_div_rare /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_alpha_rare.txt -method without_replacement
sed -i "s/-/\t0.0/g" /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_alpha_rare.txt
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -beta_div /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.txt -filename_prefix /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/beta/
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -otutab_counts2freqs /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/alpha/cynS_otutab_rare.txt -output /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_otutab_freqs.txt

echo "Diversity analysis completed"
