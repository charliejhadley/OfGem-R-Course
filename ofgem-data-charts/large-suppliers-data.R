library("tidyverse")
library("readxl")
library("janitor")

data_aggregate_costs <- read_csv("data-raw/large-legacy-suppliers-d.csv") |> 
  clean_names()
# fjweiofwoefbwoefb 
# wefwefwefwefwef
# efwffwfewefw
data_aggregate_costs |> 
  mutate(wholesale_ratio_to_direct_cost = wholesale_costs / direct_costs)


data_aggregate_costs |> 
  select(category, ends_with("costs")) |> 
  pivot_longer(ends_with("costs")) |> 
  ggplot() +
  aes(x = category,
      y = value,
      colour = name) +
  geom_line()

data_aggregate_costs |> 
  select(category, ends_with("costs")) |> 
  pivot_longer(ends_with("costs")) |> 
  ggplot() +
  aes(x = category,
      y = value,
      fill = if_else(name == "direct_costs",
                     "red",
                     "grey")) +
  geom_col() +
  scale_fill_identity()



data_aggregate_costs |> 
  select(category, ends_with("costs")) |> 
  pivot_longer(ends_with("costs")) |> 
  ggplot() +
  aes(x = category,
      y = value,
      fill = name) +
  geom_col() +
  scale_fill_discrete()

# My challenge to you.
# I want a time series chart showing:
# x axis it category
# y axis is amount
# series: is ebit, vat, bill


data_aggregate_costs |> 
  select(category, ebit, vat, bill) |> 
  pivot_longer(c(ebit, vat, bill)) |> 
  mutate(name = fct_relevel(name, c("bill", "vat", "ebit"))) |> 
  ggplot() +
  aes(x = category,
      y = value,
      fill = fct_rev(name)) +
  geom_col() +
  guides(fill = guide_legend(title = "Part of your bill"))



data_aggregate_costs |> 
  select(category, ebit, vat, bill) |> 
  pivot_longer(c(ebit, vat, bill),
               names_to = "part_of_bill",
               values_to = "amount") |> 
  mutate(part_of_bill = fct_relevel(part_of_bill, c("bill", "vat", "ebit"))) |> 
  rename(year = category) |> 
  ggplot() +
  aes(x = year,
      y = amount,
      fill = fct_rev(part_of_bill)) +
  geom_col() +
  scale_y_continuous(label = scales::label_currency()) +
  theme_minimal() +
  theme(panel.background = element_rect(fill = "lightpink", colour = "blue"), 
        panel.grid = element_line(colour = "yellow"))


theme_ofgem <- function(){
  theme_minimal(base_family = "Baskerville") +
    theme(panel.background = element_rect(fill = "lightpink", colour = "blue"), 
          panel.grid = element_line(colour = "yellow"))
}


msleep |> 
  count(vore) |> 
  ggplot() +
  aes(x = n,
      y = vore) +
  geom_col() +
  # scale_x_continuous(expand = 0) +
  theme_ofgem()

msleep |> 
  filter()

filter(msleep, sleep_total >= 12)

msleep |> 
  filter(sleep_total >= 12) |> 











