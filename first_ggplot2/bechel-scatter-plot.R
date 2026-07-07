options(download.file.method = "wininet")

library("fivethirtyeight")
library("tidyverse")

bechdel

# Add layers to ggplot2 with +
ggplot(data = bechdel) +
  aes(x = budget_2013,
      y = domgross_2013,
      colour = test) +
  geom_point() +
  geom_hline(yintercept = 0.5E9,
             colour = "red") +
  labs(title = "Bechdel",
       x = "Budget (2013 $)",
       y = "Domgross (2013 $)") +
  scale_x_continuous(label = scales::label_dollar(scale = 1E-6,
                                                  suffix = "Million",
                                                  prefix = "£")) +
  scale_y_continuous(label = scales::label_dollar(scale = 1E-6,
                                                  suffix = "Million",
                                                  prefix = "£"))

# 1. Fix the scales
# 2. Axis labels
# 3. Legend!
# 4. Add measure unit ()
# 5. Better titles
# 6. There's NOTHING that tells me if the movies are profitable.

bechdel %>% filter(budget_2013 > 0.1E9)

# ==== Colours and profitability

ggplot(data = bechdel) +
  aes(x = budget_2013,
      y = domgross_2013,
      colour = clean_test) +
  geom_point() +
  scale_colour_ordinal()

gg_bechdel_scatter <- ggplot(data = bechdel) +
  aes(x = budget_2013,
      y = domgross_2013,
      colour = binary) +
  geom_point(aes(alpha = if_else(budget_2013 < domgross_2013,
                                 1,
                                 0.7))) +
  geom_function(fun = function(x) x,
                colour = "black") +
  scale_colour_manual(values = c("FAIL" = "red",
                                 "PASS" = "green"), 
                      labels = c("FAIL" = "Fails Bechdel Test",
                                 "PASS" = "Passes Bechdel Test")) +
  guides(alpha = guide_none()) +
  annotate("text",
           label = "Profitable",
           x = 4E8,
           y = 5E8,
           angle = 25)

ggsave("gg_bechdel_scatter.png",
       gg_bechdel_scatter,
       width = 15,
       height = 15,
       units = "cm",
       bg = "transparent")


ggplot(gss_cat) +
  aes(x = age,
      y = tvhours) + 
  geom_point(aes(colour = marital)) +
  scale_colour_manual(values = c("Married" = "blue", "Never married" = "pink")) +
  labs(title = "Blue is Married and grey is anything else")







