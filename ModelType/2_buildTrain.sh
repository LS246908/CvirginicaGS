#!/bin/bash
cd ~/weighted

for i in {1..5}
do

plink2 --bfile ../data/data_Impute --make-bed --keep trn$i.txt --out Trn_$i

done

