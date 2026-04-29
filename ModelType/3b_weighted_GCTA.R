##requires GCTA output files

setwd("~/weighted/GCTA")
library(AGHmatrix); library(BEDMatrix)

snps <- as.matrix(BEDMatrix("../data/data_Impute.bed"))
file.num <- "1"

u <- read.delim(paste0("assoc_trn_", file.num, ".mlma"))$b
p <- apply(snps, 2, function(x) sum(na.omit(x))/(2*length(na.omit(x))))
pq <- p*(1-p)
u2.2pq <- (u^2)*2*pq
sum.u2.2pq <- sum(u2.2pq)

wts <- (ncol(snps)/sum.u2.2pq)*u2.2pq

g.mat <- Gmatrix(SNPmatrix = snps, method = "VanRaden", weights = wts, ploidy = 2, missingValue = NA)

saveRDS(g.mat, paste0("wGRM_", file.num, ".RDS"))