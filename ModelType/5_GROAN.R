#!/usr/bin/Rscript

library(GROAN)
setwd("~/groan/")

pheno <- read.delim("data.fam", header = F)
y <- pheno[,6]
data <- readRDS("data_imputed.RDS")

phenoReg <- "phenoRegressor.BGLR"
##change to phenoRegressor.rrBLUP for rrBLUP only

modelType <- "BayesA"
##change to BayesB, BayesC etc... as needed

##build GROAN dataset
groan.data <- createNoisyDataset(genotypes = data,
                                 phenotypes = y,
                                 covariance = NULL,
                                 extraCovariates = NULL)

#set parameters in workbech
wb <- createWorkbench(folds = 5, reps = 5, stratified = FALSE, response_type = "ordinal",
                      regressor = phrenoReg, regressor.name = modelType, 
                      type = modelType, nIter = 50000, burnIn = 5000)

print(wb)

#run GROAN
res <- GROAN.run(nds = groan.data, wb = wb)
saveRDS(res, paste0("res_", modelType, ".RDS"))



