library("tidyverse")

colours_ofgem <- tibble(
  royal_blue = c("#12446D", "#425D84", "#707E9F", "#9FA5BC", "#CED0DE"),
  sea_glass = c("#27A097", "#6AB2AB", "#97C5C0", "#BED8D5", "#E0ECEB"),
  dark_pink = c("#80154F", "#944169", "#AC6D8A", "#C49CAF", "#DFCCD7"),
  orange = c("#ED6A2C", "#F18B53", "#F6AB7D", "#FAC8A8", "#FDE4D4"),
  dark_grey = c("#2D333D", "#4D4E56", "#727079", "#9C99A0", "#CAC8CD"),
  light_purple = c("#9F85BC", "#B19DCA", "#C4B5DA", "#D7CEE6", "#EBE6F4"))

colours_ofgem <- colours_ofgem |> 
  mutate(colour_level = row_number())

colours_ofgem$orange

colours_ofgem |> 
  select(light_purple, colour_level) |> 
  filter(colour_level == 5) |> 
  pull(1)

colours_ofgem |> 
  select(light_purple, colour_level) |> 
  filter(colour_level == 5) |> 
  pull(light_purple)

# I need the level 1 colour from all colours as a vector!!

colours_ofgem |> 
  filter(colour_level == 1) |> 
  select(-colour_level) |> 
  as.character()

# Export the data

colours_ofgem |> 
  write_csv("data-raw/colours_ofgem.csv")

colours_ofgem |> 
  write_csv("~/Applications/Chrome Apps.localized/GMAIL GPCDS.app/Contents/Info.plist")

# Reading in the data

read_csv("data-raw/colours_ofgem.csv")



