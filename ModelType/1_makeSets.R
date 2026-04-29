setwd("~/weighted")

pheno <- read.delim("../data/data_Impute.fam", header = F)
for (i in 1:5) {
  tst <- sample(1:nrow(pheno), round(nrow(pheno)*0.2), F)
  name <- print(paste0("trn", i, ".txt"), quote = F)
  write.table(x = pheno[-tst,1:2], file = name, quote = F, sep ="\t", row.names = F, col.names = F)
}
