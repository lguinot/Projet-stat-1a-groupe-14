library(aws.s3)
library(base)

bucket_name <- "lguinot"
file_path <- "diffusion/projet stat/stu_qqq-2.rds"

donnees <- s3read_using(
  FUN = readRDS,
  object = file_path,
  bucket = bucket_name,
  opts = list("region" = "")
)

#Création table des données françaises
library(dplyr)

PISA_FR <- donnees %>% filter(CNT == "FRA")