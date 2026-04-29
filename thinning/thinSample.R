#!/usr/bin/Rscript

############################## Environment Set-Up ##############################
library(BGLR); library(BEDMatrix)

###change directory, thin (number of makers), and set (replicate) as needed
setwd("~/thinning/thin15k/")
thin <- "15k"
set <- "1"
prefix <- paste0("set", set, "_", thin, "_")

snps <- as.matrix(BEDMatrix(paste0(prefix, ".bed")))
y <- read.delim(paste0(prefix, ".fam"), header = F)[,6]

numTST <- round(0.2*length(y))
tst <- sample(1:length(y), numTST, replace = F)
tst <- tst[order(tst)]
saveRDS(tst, paste0("tst", prefix, ".RDS"))

yTRN <- y[-tst]   ; yTST <- y[tst]
xTRN <- snps[-tst,] ; xTST <- snps[tst,]

fm <- BGLR(yTRN, response_type = "ordinal", 
           ETA=list(list(X=xTRN, model='BayesB')),
           nIter=50000, burnIn=5000, saveAt = prefix)


saveRDS(fm, paste0(prefix, ".RDS"))
yHat_TST <- fm$mu+as.vector(xTST%*%fm$ETA[[1]]$b)

cor(yTST, yHat_TST)
