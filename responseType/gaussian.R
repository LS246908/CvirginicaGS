#!/usr/bin/Rscript

library(GROAN)
setwd("~/response/")

pheno <- read.delim("../data/data_Impute.fam", header = F)
data <- readRDS("../data/data_imputed.RDS")

##build GROAN dataset
groan.data <- createNoisyDataset(name = "Gaussian",
                                 genotypes = data,
                                 phenotypes = y,
                                 covariance = NULL,
                                 extraCovariates = NULL)

#set parameters in workbech
wb <- createWorkbench(folds = 5, reps = 5, stratified = FALSE, nIter = 50000, burnIn = 5000, 
                      regressor = phenoRegressor.BGLR, regressor.name = "BayesB", type = "BayesB")

print(wb)

#run GROAN
res <- GROAN.run(nds = groan.data, wb = wb)
saveRDS(res, "res_gauss.RDS")
