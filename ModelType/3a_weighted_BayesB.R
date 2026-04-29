#!/usr/bin/Rscript

############################## Environment Set-Up ##############################
##requires buildTrain.sh and makeSets.R
library(GROAN); library(BEDMatrix); library(scrime); library(AGHmatrix)

setwd("~/weighted/BayesB")
file.num <- "1"
iter <- 50000
burn <- 5000

############################## Run BayesB ##############################

snps <- as.matrix(BEDMatrix(paste0("../Trn_", file.num, ".bed")))
pheno <- (read.delim(paste0("../Trn_", file.num, ".fam"), header = F)[,6])

##run BayesB via GROAN

bb.model <- phenoRegressor.BGLR(phenotypes = pheno, 
                                genotypes = snps, 
                                covariances = NULL, 
                                extraCovariates = NULL, 
                                nIter = iter, burnIn = burn,  
                                type = "BayesB", 
                                response_type = "ordinal")

u <- bb.model[["extradata"]][["ETA"]][[1]][["b"]]
saveRDS(u, paste0("weightsRaw_", file.num, ".RDS"))

############################## Build wGRM ##############################

snps.all <- as.matrix(BEDMatrix("../../data/data_Impute.bed"))
p <- apply(snps.all, 2, function(x) sum(na.omit(x))/(2*length(na.omit(x))))
pq <- p*(1-p)
u2.2pq <- (u^2)*2*pq
sum.u2.2pq <- sum(u2.2pq)

wts <- (ncol(snps.all)/sum.u2.2pq)*u2.2pq

g.mat <- Gmatrix(SNPmatrix = snps.all, method = "VanRaden", weights = wts, 
                 ploidy = 2, missingValue = NA)

saveRDS(g.mat, paste0("wGRM_", file.num, ".RDS"))
