#!/usr/bin/Rscript

library(GROAN); library(BEDMatrix)

setwd("~/iter/")

pheno <- read.delim("../data/data_Impute.fam", header = F)
data <- BEDMatrix("../data/data_imputed.RDS")

###change iterations as needed
iterNum <- 1000
iterShort <- "1k"

##build GROAN dataset
groan.data <- createNoisyDataset(name = iterNum, 
                                 genotypes = data, 
                                 phenotypes = y, 
                                 covariance = NULL,
                                 extraCovariates = NULL)

#set parameters in workbech
wb <- createWorkbench(folds = 5, reps = 5, stratified = FALSE, response_type = "ordinal", 
                      regressor = phenoRegressor.BGLR, regressor.name = "BayesB", 
                      type = "BayesB", nIter = iterNum, burnIn = iterNum*0.1)

print(wb)

#run GROAN
res <- GROAN.run(nds = groan.data, wb = wb)
saveRDS(res, paste0("res_iter", iterShort, ".RDS"))
