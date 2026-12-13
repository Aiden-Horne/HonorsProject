# Loading DESeq2 Results
results_data <- read.delim("DESeq2results.tabular", header = FALSE)
colnames(results_data) <- c("GeneID", "Base Mean", "log2(FC)", "StdErr", "Wald-Stats", "P-value", "P-adj")
head(results_data)

# Generating Volcano Plot
plot(x = results_data$`log2(FC)`, 
     y = -log10(results_data$`P-adj`), 
     col = ifelse(results_data$`P-adj` < 0.05 & results_data$`log2(FC)` > 1, "red",
                  ifelse(results_data$`P-adj` < 0.05 & results_data$`log2(FC)` < -1, "blue", "grey")),
     pch = 16,
     main = "Tm9sf2 Knockout vs Control",
     xlab = "Log2 Fold Change",
     ylab = "- Log10 (P-adj)")
abline(v = c(-1, 1), lty = 2)
abline(h = -log10(0.05), lty = 2)

# Generating MA Plot
plot(x = log10(results_data$`Base Mean`), 
     y = results_data$`log2(FC)`, 
     col = ifelse(results_data$`P-adj` < 0.05, "red", "grey"),
     pch = 16,
     cex = 0.6,  # Makes the dots slightly smaller to reduce crowding
     main = "MA Plot: Mean Expression vs Fold Change",
     xlab = "Log10(Base Mean Expression)",
     ylab = "Log2 Fold Change")
abline(h = 0, lty = 2)

# Identify significant genes and export to text file for Panther analysis
sig_genes <- subset(results_data, `P-adj` < 0.05 & abs(`log2(FC)`) > 1)
write.table(sig_genes$GeneID, "panther_gene_list.txt", row.names = FALSE, col.names = FALSE, quote = FALSE)
