##requires GROAN for all model types plus weighted model results

library(GROAN); library(ggplot2); library(dplyr)

setwd("~/groan/")

res.rr <- readRDS("res_rrBLUP.RDS")
res.BA <- readRDS("res_BayesA.RDS")
res.BB <- readRDS("res_BayesB.RDS")
res.BC <- readRDS("res_BayesC.RDS")
res.BL <- readRDS("res_LASSO.RDS")
res.BRR <- readRDS("res_BRR.RDS")

res <- rbind(res.rr, res.BA, res.BB, res.BC, res.BL, res.BRR) %>% dplyr::select("regressor", "pearson")

bb.pearson <- readRDS("../weighted/BayesB/pearson_bb_wGRM.RDS")
bb.wGRM <- cbind(rep("BayesB wGRM", 5), bb.pearson)
colnames(bb.wGRM) <- c("regressor", "pearson")

gcta.pearson <- readRDS("../weighted/gcta/pearson_gcta_wGRM.RDS")
gcta.wGRM <- cbind(rep("GWAS wGRM", 5), gcta.pearson)
colnames(gcta.wGRM) <- c("regressor", "pearson")

res <- rbind(res, bb.wGRM, gcta.wGRM) %>% rename(c(Regressor = regressor, Pearson = pearson)) %>% 
  mutate(Pearson = as.numeric(Pearson))

res$Regressor <- factor(res$Regressor, levels = c("BayesA", "BayesB", "BayesC", "BL", "BRR", 
                                                  "BayesB wGRM", "GWAS wGRM", "rrBLUP"))
write.csv(res, "modelRes.csv", row.names = F)

model.aov <- aov(Pearson~Regressor, data = res)
summary(model.aov)

ggplot(data = res, aes(Regressor, Pearson)) + geom_boxplot() + theme_classic(base_size = 16) + 
  theme(legend.position = "none") + scale_x_discrete(guide = guide_axis(n.dodge = 2))

