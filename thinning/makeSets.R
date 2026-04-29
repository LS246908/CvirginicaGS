setwd("~/thinning/thin15k")
bimFile <- read.delim("../../data/data_Impute.bim", header = F)

for (i in 1:5){
  thinned <- bimFile[sample(1:nrow(bimFile), 15000, replace = F),]
  thinned$ind <- as.numeric(rownames(thinned))
  markers <- thinned[order(thinned$ind),2]
  write.table(markers, paste0("set", i, "_15k.txt"), sep = "\t", 
              quote = F, row.names = F, col.names = F)
  
}
