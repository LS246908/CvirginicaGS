plink2 --bfile ../data/data --pheno ../data/binaryMort.txt --geno --mind --hwe 1e-25 midp keep-fewhet --maf 0.01 --make-bed --out ./maf01/maf01
plink2 --bfile ../data/data --pheno ../data/binaryMort.txt --geno --mind --hwe 1e-25 midp keep-fewhet --maf 0.05 --make-bed --out ./maf05/maf05
plink2 --bfile ../data/data --pheno ../data/binaryMort.txt --geno --mind --hwe 1e-25 midp keep-fewhet --maf 0.075 --make-bed --out ./maf075/maf075
plink2 --bfile ../data/data --pheno ../data/binaryMort.txt --geno --mind --hwe 1e-25 midp keep-fewhet --maf 0.10 --make-bed --out ./maf10/maf10
