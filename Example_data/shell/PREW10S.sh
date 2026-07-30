echo "=========================================="
echo "Processing sample: PREW10S"
echo "Input file: /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/raw_data/PREW10S.fq.gz"
echo "=========================================="

echo "Step 1: Quality control"
/project/wujp/zbs/DON_pipline/final_pipeline/software/fastp -i /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/raw_data/PREW10S.fq.gz -o /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.clean.fq.gz -w 16 -j /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.json
echo -n "PREW10S" | paste - - <(jq '.summary.after_filtering.total_reads' /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.json) | awk '{print $1 "	" $2}' > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S_total_reads.txt

echo "Step 2: Convert to FASTA format"
/project/wujp/zbs/DON_pipline/final_pipeline/software/seqtk seq -a /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.clean.fq.gz > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.fa
awk 'BEGIN{FS=""; OFS=""; id=1} /^>/ {print ">PREW10S_"id++; next} {print}' /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.fa > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa

echo "=========================================="
echo "Processing ureC (Similarity: 73.33%, Coverage: 50%)"
echo "=========================================="
/project/wujp/zbs/DON_pipline/final_pipeline/software/diamond blastx -d /project/wujp/zbs/DON_pipline/final_pipeline/database/ureC.dmnd -q /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa -o /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.txt -e 1e-05 --id 73.33 --query-cover 50 -f 6 -p 140 -k 1
paste -d "	" <(echo -n "PREW10S") <(cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.txt | cut -f1 | sort | uniq | wc -l) > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.result.txt
cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.txt | cut -f1 | sort | uniq > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.id
/project/wujp/zbs/DON_pipline/final_pipeline/software/seqtk subseq /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.id > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.target.fa
/project/wujp/zbs/DON_pipline/final_pipeline/software/blastx -db /project/wujp/zbs/DON_pipline/final_pipeline/database/ureC -query /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.target.fa -out /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.tax_result.txt -max_target_seqs 1 -outfmt "6 qseqid qlen sseqid sgi slen pident length mismatch gapopen qstart qend sstart send evalue bitscore staxid ssciname" -num_threads 50 -evalue 1e-3
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/tax_statistics.py ureC PREW10S /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/ureC_PREW10S.tax_result.txt
# Calculate ureC CPM/RPKM values
TOTAL_READS=$(cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S_total_reads.txt | cut -f2)
echo "Total reads: $TOTAL_READS"
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_cpm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S PREW10S $TOTAL_READS ureC 1714

echo "=========================================="
echo "Processing cynS (Similarity: 42.31%, Coverage: 50%)"
echo "=========================================="
/project/wujp/zbs/DON_pipline/final_pipeline/software/diamond blastx -d /project/wujp/zbs/DON_pipline/final_pipeline/database/cynS.dmnd -q /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa -o /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.txt -e 1e-05 --id 42.31 --query-cover 50 -f 6 -p 140 -k 1
paste -d "	" <(echo -n "PREW10S") <(cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.txt | cut -f1 | sort | uniq | wc -l) > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.result.txt
cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.txt | cut -f1 | sort | uniq > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.id
/project/wujp/zbs/DON_pipline/final_pipeline/software/seqtk subseq /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.id > /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.target.fa
/project/wujp/zbs/DON_pipline/final_pipeline/software/blastx -db /project/wujp/zbs/DON_pipline/final_pipeline/database/cynS -query /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.target.fa -out /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.tax_result.txt -max_target_seqs 1 -outfmt "6 qseqid qlen sseqid sgi slen pident length mismatch gapopen qstart qend sstart send evalue bitscore staxid ssciname" -num_threads 50 -evalue 1e-3
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/tax_statistics.py cynS PREW10S /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/cynS_PREW10S.tax_result.txt
# Calculate cynS CPM/RPKM values
TOTAL_READS=$(cat /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S_total_reads.txt | cut -f2)
echo "Total reads: $TOTAL_READS"
python3 /project/wujp/zbs/DON_pipline/final_pipeline/sub/calculate_cpm.py /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S PREW10S $TOTAL_READS cynS 454

echo "Cleaning up temporary files"
rm -rf /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.clean.fq.gz
rm -rf /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.fa
rm -rf /project/wujp/zbs/nosZ/ninth_paper_20260307/pipeline/fin_fq/PREW10S/PREW10S.rename.fa
echo "Sample PREW10S processing completed"
