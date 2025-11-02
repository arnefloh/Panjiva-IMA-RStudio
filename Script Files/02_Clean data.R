# Load libraries
library (tidyverse)
library(janitor)

# Load data
raw.data <- read_rds("Import/all-import-files-arne-floh.rds")
my.data <- raw.data |> clean_names()

# Explore data
glimpse(my.data)

# Change variable type
my.data <- my.data |> mutate(
    across(contains("value"), as.numeric)
)

my.data <- my.data  |> 
    mutate(across(contains("date"), ~ as.Date(as.numeric(.), origin = "1899-12-30")))

my.data <- my.data |> mutate(
    consignee_fct = as_factor(consignee),
    shipper_fct = as_factor(shipper),
    shipment_origin_fct = as_factor(shipment_origin),
    transport_method_fct = as_factor(transport_method),
    )

glimpse(my.data)

my.data |> count(shipment_origin_fct) |> arrange(desc(n))
my.data |> count(transport_method_fct) |> arrange(desc(n))


# Clean value variable
summary(my.data$value_usd)
summary(my.data$value_of_goods_usd)
summary(my.data$value_of_goods_usd_2)

my.data |> summarise(n = sum (!is.na(value_of_goods_usd)))
my.data |> summarise(n = sum (!is.na(value_of_goods_usd_2)))

my.data <- my.data |> mutate(
    value_of_goods_usd_all = coalesce(value_of_goods_usd, value_of_goods_usd_2))

my.data |> summarise(n = sum (!is.na(value_of_goods_usd_all)))

# Clean date
my.data |> summarise(n = sum (!is.na(arrival_date)))
my.data |> summarise(n = sum (!is.na(shipment_date)))

my.data <- my.data |> mutate(
            arrival_date_year = year(arrival_date)
)

# 

# Select variables
my.data_cleaned <- my.data |> select(consignee_fct, shipper_fct, shipment_origin_fct,
                             transport_method_fct, arrival_date_year,value_of_goods_usd_all) |> 
                    drop_na(value_of_goods_usd_all)

write_rds(my.data_cleaned, "Data/all-import-files-cleaned-arne-floh.rds")
