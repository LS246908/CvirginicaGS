setwd("~/weighted/gcta/")

library(ggplot2, lib.loc = .libPaths()[2])
library(GROAN); library(caret)

pheno <- read.delim("data_Impute.fam", sep = "", header = F)[,c(1,6)]
pears.cor <- rep(NA, 5)

for(i in 1:5){
  g.mat <- readRDS(paste0("wGRM_", i, ".RDS"))
  trn.names <- read.delim(paste0("../trn", i, ".txt"), header = F)
  trn <- which(pheno[,1] %in% trn.names[,1])
  tst <- which(!(pheno[,1] %in% trn.names[,1]))
  pheno.tst <- pheno[,2]
  pheno.tst[tst] <- NA
  
  res.predict <- phenoRegressor.rrBLUP(phenotypes = pheno.tst, genotypes = NULL,
                                       covariances = g.mat)
  
  pears.cor[i] <- cor(res.predict$predictions[tst], pheno[tst,2])
  saveRDS(res.predict, paste0("res_pred_", i, ".RDS"))
  print(paste0("Rep ", i, " complete"), quote = F)
}

mean(pears.cor)

saveRDS(pears.cor, "pearson_gcta_wGRM.RDS")
