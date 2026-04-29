#!/bin/bash
###requires makeSets
cd ~/modelPaper/louisiana/thinning/thin15k


plink2 --bfile ../data/data_Impute --extract set1_15k.txt --make-bed --out set1_15k
plink2 --bfile ../data/data_Impute --extract set2_15k.txt --make-bed --out set2_15k
plink2 --bfile ../data/data_Impute --extract set3_15k.txt --make-bed --out set3_15k
plink2 --bfile ../data/data_Impute --extract set4_15k.txt --make-bed --out set4_15k
plink2 --bfile ../data/data_Impute --extract set5_15k.txt --make-bed --out set5_15k
