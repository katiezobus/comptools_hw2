#!/usr/bin/env Rscript
library(readr)
library(tidyr)
library(dplyr)
library(ggplot2)

# 1. Read the dataset and reshape to long format (one row per fish x gene)
wide <- read_tsv("data/Stickle_RNAseq.tsv")

long <- pivot_longer(
  wide,
  cols = -c(Individual, Genotype, Microbiota, `Geno&Micro`),
  names_to = "gene",
  values_to = "count"
)

# 4. Calculate mean and variance for every gene
# Compute all-gene stats first so we have variance to rank and pick the top 4 genes

by_gene <- group_by(long, gene)
gene_stats <- summarise(
  by_gene,
  mean = mean(count),
  variance = var(count),
  .groups = "drop"
)
write_csv(gene_stats, "results/gene_mean_variance.csv")

# 2. I picked the 4 genes with the highest variance across all 80 fish b/c
# High-variance genes show the biggest differences in expression across fish (also cause I calculated it in 4 made this a convenient choice)

ordered_genes <- arrange(gene_stats, desc(variance))
top4 <- head(ordered_genes$gene, 4)

# 3. Calculate mean, median, and sd per Genotype x Microbiota for the 4 genes

top4_rows <- filter(long, gene %in% top4)
by_group <- group_by(top4_rows, Genotype, Microbiota, gene)
group_summary <- summarise(
  by_group,
  mean = mean(count),
  median = median(count),
  sd = sd(count),
  .groups = "drop"
)
write_csv(group_summary, "results/top4_genes_group_summary.csv")

# 5a. violin + points plot for the 4 genes

top4_rows$gene <- factor(top4_rows$gene, levels = top4)

p_violin <- ggplot(top4_rows, aes(x = `Geno&Micro`, y = count)) +
  geom_violin(trim = FALSE, alpha = 0.5) +
  geom_point(position = position_jitter(width = 0.08, height = 0), alpha = 0.7, size = 1.5) +
  facet_wrap(~gene, scales = "free_y") +
  labs(x = "Genotype & Microbiota", y = "Count") +
  theme_bw()

ggsave("results/top4_genes_violin.svg", plot = p_violin, width = 8, height = 6)
ggsave("results/top4_genes_violin.png", plot = p_violin, width = 8, height = 6, dpi = 300)

# 5b. log-log mean-variance plot across all genes; variance = mean line
pos_stats <- filter(gene_stats, mean > 0, variance > 0)

p_mv <- ggplot(pos_stats, aes(x = mean, y = variance)) +
  geom_point(alpha = 0.65, size = 1.5) +
  geom_abline(slope = 1, intercept = 0, linetype = "dashed", color = "red") +
  scale_x_log10() +
  scale_y_log10() +
  labs(x = "Mean Count (log10)", y = "Variance (log10)") +
  theme_bw()

ggsave("results/mean_variance_log.svg", plot = p_mv, width = 6.5, height = 5.5)
ggsave("results/mean_variance_log.png", plot = p_mv, width = 6.5, height = 5.5, dpi = 300)
