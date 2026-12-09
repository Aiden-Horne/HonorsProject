# Loading data & putting it into a variable
counts_data <- read.csv("GSE304904_counts.csv", row.names = 1)

# Seeing what the dataset looks like
head(counts_data)
dim(counts_data)
str()

#