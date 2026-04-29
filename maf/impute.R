#!/usr/bin/Rscript

maf <- "maf01"
setwd(paste0("~/maf/", maf))

library(scrime); library(BEDMatrix)

data <- as.matrix(BEDMatrix(paste0(maf, ".bed")))
data.add <- data + 1
data.impute <- knncatimpute(x = data.add, dist = "smc", nn = 4)
sum(is.na(data.impute))
data2 <- data.impute - 1
saveRDS(data2, file = paste0(maf, "_impute.RDS"))

