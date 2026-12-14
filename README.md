Differential Gene Expression Analysis of Tm9sf2 Knockout in Mouse Lung Adenocarcinoma

Aiden Horne (aph6028@psu.edu)

Penn State University

Project Overview

Non-small cell lung cancer (NSCLC) is one of the leading causes of cancer-related mortality worldwide. Tumors have developed resistance to immunotherapy
through “immune evasion”. Understanding the specific genes that drive this evasion is critical for developing therapies that can overcome that resistance.
Recent screening efforts have identified the gene Tm9sf2 as a potential regulator of this immune evasion in NSCLC. This study will inquire about how the
loss of Tm9sf2 alters the global transcriptomic profile of NSCLC cells, and which specific biological pathways are disrupted. By performing a complete
differential gene expression analysis on bulk RNA-sequencing data from wild-type (control) and Tm9sf2-knockout mouse lung adenocarcinoma cells, this
project aims to quantify the genetic impact of Tm9sf2 and map the functional pathways that allow these tumors to resist the immune system.

Data Source

Paired-end RNA-sequencing reads for Mus musculus KP-1 cells were obtained from NCBI GEO (Accession: GSE304904).
Mus musculus reference genome (GRCm39 primary assembly) and gene annotation (Release 110 GTF) were both obtained from Ensembl.

Analysis

Galaxy was used for heavy data processing and RStudio (via the Penn State Roar Collab Cluster) was used for statistical analysis and visualization.
Quality control was performed by FastQC, trimming by Trimmomatic, alignment (to GRCm39) by HISAT2, quantification by featureCounts, differential
expression by DESeq2, and pathway analysis by PANTHER Classification System.

Project Journey

This repository's commit history reflects the learning process throughout this honors project. An early commit shows unintentional downloading of pre-processed
.csv results from GEO, which I later removed to clean up my script and folder. These results, however, did give me a foundation for the end result that I was
aiming for, and achieved, in my analyses. Overall, doing this analysis from scratch allowed me to actively develop and practice core bioinformatics skills 
including command-line cluster computing, RNA-seq data processing, coding with R, biological pathway interpretation, and Git version control. 
