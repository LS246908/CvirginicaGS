setwd("~/response")
library(BGLR); library(tidyverse); library(BEDMatrix); library(scrime)

rep <- 1

fam <- read.delim("../data/data_Impute.fam", header = F)
DtD <- read.delim("../data/DtDmort.txt", header = F)
pheno <- DtD[DtD$V1 %in% fam$V1,]
pheno <- pheno[order(match(pheno$V1, fam$V1)),]

###adjust bounds as desired
lowerLim <- 44
upperLim <- 200

y <- pheno[,3]
a <- ifelse(is.na(y), lowerLim, NA)
b <- ifelse(is.na(y), upperLim, NA)

snps <- readRDS("../data/challenge_imputed.RDS")

numTST <- round(0.2*length(y))
tst <- sample(1:length(y), numTST, replace = F)
tst <- tst[order(tst)]
saveRDS(tst, "tst1.RDS")

yTRN <- y[-tst]   ; yTST <- y[tst]
aTRN <- a[-tst]   ; aTST <- a[tst]
bTRN <- b[-tst]   ; bTST <- b[tst]
xTRN <- snps[-tst,] ; xTST <- snps[tst,]

fm <- BGLR(y = yTRN, a = aTRN, b = bTRN, 
           ETA=list(list(X=xTRN, model='BayesB', saveEffects = T)), 
           nIter=50000, burnIn=5000, saveAt = paste0("censored", rep, "_"))

saveRDS(fm, pasteo("fm_censored", rep, ".RDS"))

yHat_TST <- fm$mu+as.vector(xTST%*%fm$ETA[[1]]$b)

full <- which(!is.na(yTST))
cor(as.numeric(yTST)[full], yHat_TST[full])
