#!/usr/bin/Rscript

############################## Environment Set-Up ##############################
library(BGLR); library(BEDMatrix)

###change allele major allele frequency threshold (maf) and replicate number (rep) as needed
maf <- "maf01"
rep <- "1"

setwd(paste0("~/maf/", maf))

snps <- as.matrix(BEDMatrix(paste0(maf," _impute.RDS")))
fam <- read.delim("MAF01impute.fam", header = F)
fam <- read.delim(paste0(maf, ".fam"), header = F)

numTST <- round(0.2*length(y))
tst <- sample(1:length(y), numTST, replace = F)
tst <- tst[order(tst)]
saveRDS(tst, paste0("tst", rep, ".RDS"))

yTRN <- y[-tst]   ; yTST <- y[tst]
xTRN <- snps[-tst,] ; xTST <- snps[tst,]

fm <- BGLR(yTRN, response_type = "ordinal", 
           ETA=list(list(X=xTRN, model='BayesB')),
           nIter=50000, burnIn=5000, saveAt = paste0(maf, ".", rep, "_"))

saveRDS(fm, paste0(maf, ".", rep, ".RDS"))

yHat_TST <- fm$mu+as.vector(xTST%*%fm$ETA[[1]]$b)

cor(yTST, yHat_TST)
