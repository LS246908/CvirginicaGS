library(scales); library(ggplot2); library(dplyr)
setwd("~/path/to/working/dir")

burnIn1p <- readRDS("res_burnIn1.RDS")
burnIn10p <- readRDS("res_burnIn10.RDS")
burnIn25p <- readRDS("res_burnIn25.RDS")
burnIn50p <- readRDS("res_burnIn50.RDS")

res.BI <- rbind(burnIn1p, burnIn10p, burnIn25p, burnIn50p) %>% 
  dplyr::select(c(dataset.train, pearson)) %>% 
  rename(Pearson = pearson, BurnIn = dataset.train) %>% 
  mutate(Pearson = as.numeric(Pearson))

write.csv(res.BI, "BIres.csv", row.names = F)

aov.BI <- aov(Pearson~BurnIn, data = res.BI)
summary(aov.BI)

ggplot(data = res.BI, aes(BurnIn, Pearson, fill = BurnIn)) + geom_boxplot() + 
  theme_classic(base_size = 16) + theme(legend.position = "none") 

