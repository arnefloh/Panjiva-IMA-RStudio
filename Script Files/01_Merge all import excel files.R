# Load packages
library(tidyverse)
library(fs)
library(readxl)
library(writexl)



# Merge files and save it 

data <- dir_ls("Import/", glob = "*.xlsx") |> 
    map_df(~read_excel(.x, sheet = 1, col_types = "text")) 

glimpse(data)

# MWrite rds files
write_rds(data, "Data/all-import-files-arne-floh.rds")
