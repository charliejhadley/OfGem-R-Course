library("tidyverse")

starwars |> 
  group_by(homeworld, species) |> 
  summarise(mean_height = mean(height, na.rm = TRUE),
            max_height = max(height, na.rm = TRUE))


gss_cat |> 
  group_by(marital, race) |> 
  summarise(mean_tv_hours = mean(tvhours, na.rm = TRUE))
