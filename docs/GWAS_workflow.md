# GWAS分析时，OmiGA会根据基因组数据均匀抽取若干个SNP位点估算膨胀系数（GC lambda）
--lambda-snps int # 指定估算膨胀系数的变异位点数量，默认值：1e6
--lambda-phenos int # 指定用于计算膨胀系数的表型数量
--lambda-only # 仅输出lambda值文件
ntasks=20
for i in $(seq ${ntasks})
do
omiga --mode gwas --genotype ${geno} --phenotype ${pheno} --covariates ${covar}
--multi-task ${ntasks} ${i} --prefix ${prefix} --output-dir ${output_dir} --thread 10
done