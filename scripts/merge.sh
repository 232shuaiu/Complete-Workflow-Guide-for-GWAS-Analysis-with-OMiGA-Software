#!/bin/bash
#SBATCH --job-name=manhattan_plot
#SBATCH --output=manhattan_%j.log
#SBATCH --error=manhattan_%j.err
#SBATCH --cpus-per-task=18
#SBATCH --partition=xahcnormal
#SBATCH --mem=16G
#SBATCH --time=02:00:00

# 加载必要的模块
module load R/3.6.3-gcc-7.3.1

# 解压所有文件
echo "正在解压文件..."
for file in BFT_100.assoc_pairs.*.txt.gz; do
    echo "解压: $file"
    gunzip -c "$file" > "${file%.gz}"
done

# 合并所有文件
echo "正在合并文件..."
head -1 BFT_100.assoc_pairs.1.txt > BFT_100_combined.txt  # 保存表头
for i in {1..18}; do
    file="BFT_100.assoc_pairs.${i}.txt"
    if [ -f "$file" ]; then
        echo "合并: $file"
        tail -n +2 "$file" >> BFT_100_combined.txt  # 跳过表头
    fi
done

# 运行R脚本绘制曼哈顿图
echo "正在绘制曼哈顿图..."
Rscript manhattan_plot.R

# 清理临时文件（可选）
echo "清理临时文件..."
for i in {1..18}; do
    file="BFT_100.assoc_pairs.${i}.txt"
    if [ -f "$file" ]; then
        rm "$file"
    fi
done

echo "处理完成！"