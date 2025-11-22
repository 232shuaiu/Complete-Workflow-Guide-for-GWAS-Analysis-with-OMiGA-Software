#!/bin/bash
#SBATCH --job-name=BFT_GWAS           # 任务名称
#SBATCH --output=SL_gwas_%j.log       # 输出日志文件
#SBATCH --error=SL_gwas_%j.err        # 错误日志文件
#SBATCH --cpus-per-task=20            # 每个任务使用的CPU核数
#SBATCH --partition=xahcnormal

# 循环处理所有匹配的文件
for file in BFT_100.assoc_pairs*; do
    /work/home/scau_zhangz_slu/OmiGA-build-v1.1.4/bin/omiga \
        --mode gwas \
        --genotype "/work/home/scau_zhangz_slu/GWAS/gwas_data/genotype/OmiGA_Training_gwas_PUBl_DD_50K_V1_BFT" \
        --phenotype "/work/home/scau_zhangz_slu/GWAS/gwas_data/expression/OmiGA_Training_gwas_PUBl_DD_BFT_100_data.txt" \
        --covariates "/work/home/scau_zhangz_slu/GWAS/gwas_data/covariates/OmiGA_Training_gwas_PUBl_DD_BFT_100_covar.txt" \
        --prefix "BFT_100_$(basename "$file")" \
        --output-dir "/work/home/scau_zhangz_slu/GWAS/gwas_data" \
        --thread 20 \
        --lambda-phenos 1
done