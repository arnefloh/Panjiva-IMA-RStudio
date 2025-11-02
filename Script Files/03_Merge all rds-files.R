# Merge all rds files
folder <- ("Data/")

files <- dir_ls(folder, glob = "*.rds", type = "file")

dat <- files  |> 
    set_names(path_file(files))  |>      # names become ids for .id=
    map(~ readRDS(.x)  |>  as_tibble())  |> 
    bind_rows(.id = "file")             # row-bind + keep source file

write_rds(dat, "Data/group_x.rds")

summary(dat)          

glimpse(dat)
