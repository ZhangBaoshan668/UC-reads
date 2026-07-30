#!/bin/bash
echo "Starting feature analysis (OTU clustering)"

echo "Processing ureC OTU clustering"
sed -i "s/_[0-9][0-9]*$//" /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_merged_target.fa 2>/dev/null || true
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -fastx_uniques /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_merged_target.fa -fastaout /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_uniques.fa -sizeout -relabel OTU_ -minuniquesize 2
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -cluster_fast /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_uniques.fa -centroids /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_otus.fa -uc /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_clusters.uc -id 0.86 -minsize 2
/project/wujp/zbs/DON_pipline/final_pipeline/software/vsearch --usearch_global /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_merged_target.fa --db /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_otus.fa --id 0.86 --threads 140 --otutabout /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/ureC/ureC_otutab.txt

echo "Processing cynS OTU clustering"
sed -i "s/_[0-9][0-9]*$//" /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_merged_target.fa 2>/dev/null || true
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -fastx_uniques /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_merged_target.fa -fastaout /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_uniques.fa -sizeout -relabel OTU_ -minuniquesize 2
/project/wujp/zbs/DON_pipline/final_pipeline/software/usearch -cluster_fast /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_uniques.fa -centroids /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_otus.fa -uc /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_clusters.uc -id 0.81 -minsize 2
/project/wujp/zbs/DON_pipline/final_pipeline/software/vsearch --usearch_global /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_merged_target.fa --db /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_otus.fa --id 0.81 --threads 140 --otutabout /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/merge/cynS/cynS_otutab.txt

echo "Feature analysis completed"
