library("tidyverse")

gss_cat

msleep |> 
  count(vore)

data_average_vore_sleep <- msleep |> 
  group_by(vore) |> 
  summarise(mean_sleep_total = mean(sleep_total))
  
msleep |> 
  group_by(vore) |> 
  mutate(mean_sleep_total = mean(sleep_total))


data_average_vore_sleep |> 
  ggplot() +
  aes(x = mean_sleep_total,
      y = vore) +
  geom_col()

# We have three ways we could sort this variable:
# 1. Alphabetical
# 2. From largest category to smallest is coming from the data. We do this with fct_reorder()
# 3. From most meat to least meat is coming from an external ordering. We do this with fct_relevel()

## Let's order from largest to smallest!

data_average_vore_sleep |> 
  mutate(vore = fct_na_value_to_level(vore, level = "Unknown diet")) |> 
  mutate(vore = fct_reorder(vore, mean_sleep_total)) |> 
  ggplot() +
  aes(x = mean_sleep_total,
      y = vore) +
  geom_col()

## Let's order by an order we care about NOT in the data!

vec_order_vore_meatiness <- c("carni", "omni", "insecti", "herbi", "Unknown diet")

vec_colours_vore <- set_names(as.character(colours_ofgem[1, 1:5]), vec_order_vore_meatiness)
  
data_average_vore_sleep |> 
  mutate(vore = fct_na_value_to_level(vore, level = "Unknown diet")) |> 
  mutate(vore = fct_relevel(vore, vec_order_vore_meatiness)) |> 
  ggplot() +
  aes(x = mean_sleep_total,
      y = fct_rev(vore)) +
  geom_col(aes(fill = vore)) +
  scale_x_continuous(expand = 0) +
  scale_fill_manual(values = vec_colours_vore) +
  labs(x = "hours of sleep",
       y = "",
       title = "How diet type affects average hours per day sleeping in mammals") +
  theme_minimal()





## ==== Over achieving

library("ggtext")

data_average_vore_sleep |> 
  mutate(vore = fct_na_value_to_level(vore, level = "Unknown diet")) |> 
  mutate(vore = fct_relevel(vore, vec_order_vore_meatiness)) |> 
  ggplot() +
  aes(x = mean_sleep_total,
      y = fct_rev(vore)
      ) +
  geom_col(aes(fill = vore)) +
  scale_x_continuous(expand = 0) +
  scale_fill_manual(values = vec_colours_vore) +
  labs(x = "hours of sleep",
       y = "",
       title = "<b><span style='color:#80154F'>Insectivorous mammals</span></b> sleep the most hours per day") +
  theme_minimal() +
  theme(plot.title = element_markdown())


