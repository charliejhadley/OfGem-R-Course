library("tidyverse")
library("gapminder")

gapminder |> 
  mutate(new_thing = pop * lifeExp)

gapminder |> 
  group_by(year, continent) |> 
  mutate(mean_gdp = mean(gdpPercap))

continental_gdp <- gapminder |> 
  group_by(year, continent) |> 
  summarise(mean_gdp = mean(gdpPercap))

continental_gdp |> 
  ggplot() +
  aes(x = year,
      y = mean_gdp) +
  geom_line(aes(colour = continent),
            linewidth = 2) +
  labs(x = "",
       y = "Mean GDP per capita") +
  scale_colour_discrete(name = "Continent")


financial_crises <- tribble(
  ~crisis, ~start, ~end,
  "International Debt Crisis", 1981, 1989,
  "East Asian Economic Crisis", 1997, 2001
)
financial_crises

continental_gdp |> 
  ggplot() +
  aes(x = year,
      y = mean_gdp) +
  geom_rect(data = financial_crises,
            aes(xmin = start, xmax = end,
                ymin = -Inf, ymax = Inf),
            inherit.aes = FALSE) +
  geom_line(aes(colour = continent),
            linewidth = 2) +
  scale_colour_discrete(name = "Region")


continental_gdp |> 
  ggplot() +
  aes(x = year,
      y = mean_gdp) +
  geom_rect(data = financial_crises,
            aes(xmin = start, xmax = end,
                ymin = -Inf, ymax = Inf),
            inherit.aes = FALSE) +
  geom_line(aes(colour = continent),
            linewidth = 2) +
  guides(colour = guide_legend(title = "Hello!", 
                               direction = "horizontal", 
                               position = "top"))

continental_gdp |> 
  ggplot() +
  aes(x = year,
      y = mean_gdp) +
  geom_rect(data = financial_crises,
            aes(xmin = start, xmax = end,
                ymin = -Inf, ymax = Inf),
            inherit.aes = FALSE) +
  geom_line(aes(colour = continent),
            linewidth = 2) +
  ggthemes::theme_wsj()










