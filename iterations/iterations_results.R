setwd("~/iter/")

library(ggplot2); library(tidyverse); library(scales); library(multcomp)

iter100 <- readRDS("res_iter100.RDS")
iter1k <- readRDS("res_iter1k.RDS")
iter10k <- readRDS("res_iter10k.RDS")
iter50k <- readRDS("res_iter50k.RDS")
iter100k <- readRDS("res_iter100k.RDS")
iter250k <- readRDS("res_iter250k.RDS")
iter500k <- readRDS("res_iter500k.RDS")

res.iter <- rbind(iter100, iter1k, iter10k, iter50k, iter100k, iter250k, iter500k) %>% 
  dplyr::select(c(dataset.train, pearson)) %>% 
  rename(c(Pearson = pearson, Iterations = dataset.train))

res.iter$Iterations <- factor(res.iter$Iterations, ordered = T, 
                              levels = c("100", "1000", "10k", "50k", "100k", "250k", "500k"))

aov.iter <- aov(Pearson~Iterations, data = res.iter)
summary(aov.iter)

ggplot(data = iter.summ, aes(Iterations, mean)) + geom_point() + 
  geom_text(data = iter.summ, mapping = aes(label = letters, x = logIter, y = 0.2 + mean)) + 
  theme_classic(base_size = 16) + ylim(c(0, 0.85)) + 
  geom_errorbar(aes(ymin = mean-sd, ymax = mean+sd), width = 500) + 
  xlab("Iterations") + ylab("Prediction Accuracy") + 
  scale_x_continuous(labels = label_comma())

write.csv(res.iter, "iterRes.csv", row.names = F)
