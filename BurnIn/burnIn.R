#!/usr/bin/Rscript

library(GROAN)
setwd("~/burnIn")

pheno <- read.delim("../data/data.fam", header = F)
y <- pheno[,6]
data <- readRDS("data_imputed.RDS")
iter <- 50000
##change multiplier as needed
burn <- iter*0.01

##build GROAN dataset; change name as needed
groan.data <- createNoisyDataset(name = "Burn-in 1%", 
                                 genotypes = data, 
                                 phenotypes = y, 
                                 covariance = NULL,
                                 extraCovariates = NULL)

#set parameters in workbech
wb <- createWorkbench(folds = 5, reps = 5, stratified = FALSE, response_type = "ordinal", 
                      regressor = phenoRegressor.BGLR, type = "BayesB", nIter = iter, burnIn = burn)

#run GROAN
res <- GROAN.run(nds = groan.data, wb = wb)

#save results; change file name as needed
saveRDS(res, "res_burnIn1.RDS")
