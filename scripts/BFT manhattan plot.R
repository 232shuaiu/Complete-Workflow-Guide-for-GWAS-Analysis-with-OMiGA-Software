#!/work/share/acrdpdqvby/soft/conda/miniconda3/envs/R4.3_env/bin/Rscript
#SBATCH -J slu
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -p xahcnormal
#SBATCH -o slu_% x.out

install.packages(manhattan)
install.packages(ggplot2)
install.packages(qqman)
install.packages(dplyr)
install.packages(compete)
library(qqman)
library(dplyr)
library(ggplot2)
gwas_data <- read.table(
  file = "BFT_100_combined.txt", 
  header = TRUE,                  
  sep = "\t",                    
  stringsAsFactors = FALSE,      
  na.strings = c("NA", ".", "-")  
)

# 设置工作目录
setwd("/Users/shuailu/Desktop/编程/GWAS")

# 加载必要包
library(ggplot2)
library(dplyr)

# 读取数据
plot_data_tight <- plot_data_compact %>%
  mutate(BP_cum = BP_rel * 5e4 + 6e4 * (CHR - 1))

axis_centers_tight <- 6e4 * (0:17) + 2.5e4

manhattan_tight <- ggplot(plot_data_tight, aes(x = BP_cum, y = -log10(P), color = as.factor(CHR %% 2))) +
  geom_rect(data = data.frame(
    xmin = 6e4 * (0:17), 
    xmax = 6e4 * (1:18),
    ymin = -Inf, 
    ymax = Inf,
    fill = rep(c("white", "gray95"), 9)
  ), aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax, fill = fill),
  alpha = 0.3, inherit.aes = FALSE) +
  
  scale_fill_manual(values = c("white" = "white", "gray95" = "gray95")) +
  
  geom_point(alpha = 0.7, size = 1.2, shape = 16) +
  scale_color_manual(values = c("#1E90FF", "#FF8C00")) +
  
  scale_x_continuous(
    name = "Chromosome",
    breaks = axis_centers_tight,
    labels = 1:18,
    expand = c(0.005, 0.005),
    limits = c(0, 6e4 * 18)
  ) +
  
  scale_y_continuous(expand = c(0.02, 0.02)) +
  
  geom_hline(yintercept = -log10(5e-8), linetype = "dashed", color = "red") +
  geom_hline(yintercept = -log10(1e-5), linetype = "dashed", color = "blue") +
  
  labs(
    title = "BFT Manhattan Plot",
    y = "-log10(p-value)"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    panel.grid.major.x = element_blank(),
    panel.grid.minor.x = element_blank()
  )

print(manhattan_tight)
