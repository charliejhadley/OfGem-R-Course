## ----setup, include=FALSE---------------------------------------------------------------------------------------------------------------------------------------------------
knitr::opts_chunk$set(fig.width=10, fig.height=6, fig.path='Figs/', warning=FALSE, message=FALSE, cache=TRUE)
library("htmltools")
library("sf")
library("stars")
library("mapview")
library("leaflet")
library("leaflet.extras")
library("readxl")
library("janitor")
library("tidyverse")
library("rnaturalearthdata")
library("politicaldata")
library("albersusa")
library("ggtext")
library("DT")


## ---- eval=TRUE, echo = FALSE, fig.dim=c(5,6), dpi=150----------------------------------------------------------------------------------------------------------------------
pres_2016 <- pres_results %>%
  filter(year == 2016) %>%
  mutate(winner = if_else(dem > rep, "Democrat", "Republican"))

usa_sf <- usa_sf()
pres_2016_sf <- usa_sf %>%
  left_join(pres_2016,
            by = c("iso_3166_2" = "state"))

ggplot() +
  geom_sf(data = pres_2016_sf,
          aes(fill = winner)) +
  scale_fill_manual(values = c("Democrat" = "#516DA9",
                               "Republican" = "#FF4A49")) +
  theme_void(base_size = 16) +
  labs(title = "States won by <span style='color:#516DA9'>**Hillary Clinton**</span> and <span style='color:#FF4A49'>**Donald Trump**</span> 
       in the 2016 Presidential race") +
  theme(plot.title = element_textbox_simple()) +
  guides(fill = guide_none())


## ---- eval=TRUE, echo=FALSE, fig.dim=c(5,6), dpi=150------------------------------------------------------------------------------------------------------------------------
uk_authority_shp <- read_sf("data/local-authority-shapefiles")

referendum_votes <- read_csv("https://data.london.gov.uk/download/eu-referendum-results/52dccf67-a2ab-4f43-a6ba-894aaeef169e/EU-referendum-result-data.csv") 
referendum_votes <- clean_names(referendum_votes)

referendum_votes <- referendum_votes %>%
  select(area_code, area, electorate, votes_cast, valid_votes, pct_remain, pct_leave)


referendum_votes <- referendum_votes %>%
  mutate(result = case_when(pct_remain > pct_leave ~ "Remain",
                            pct_remain < pct_leave ~ "Leave"))

brexit_by_authority <- uk_authority_shp %>%
  dplyr::inner_join(referendum_votes,
                    by = c("lad17cd" = "area_code")) %>%
  select(area, electorate, result, votes_cast, valid_votes, pct_remain, pct_leave, everything())


brexit_by_authority %>%
  ggplot() +
  geom_sf(aes(fill = result),
          colour = "white",
          lwd = 0.1) +
  scale_fill_manual(values = c("Leave" = "#005ea7", "Remain" = "#ffb632")) +
  theme_void(base_size = 16) +
  labs(title = "Constituencies that voted <span style='color:#005ea7'>**Leave**</span> and <span style='color:#ffb632'>**Remain**</span> in the 2016 Brexit Referendum") +
  theme(plot.title = element_textbox_simple(minwidth = unit(5, "in"),
                                            maxwidth = unit(8, "in"))) +
  guides(fill = guide_none())


## ---- out.height='280px'----------------------------------------------------------------------------------------------------------------------------------------------------
library("rnaturalearthdata")
library("mapview")
countries110 %>% 
  st_as_sf() %>% 
  mapview()


## ---- out.height='200px'----------------------------------------------------------------------------------------------------------------------------------------------------
scotland_sf <- read_sf("data/scotland-shapefiles/")
mapview(scotland_sf)


## ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
scotland_survey <- read_csv("data/local_authority_services_and_performance_qs.csv")


## ---- echo=FALSE------------------------------------------------------------------------------------------------------------------------------------------------------------
scotland_survey %>% 
  datatable(height = "450px",
            extensions = "Responsive", 
            rownames = FALSE)


## ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
influence_decisions <- scotland_survey %>% 
  filter(
    local_authority_services_and_performance ==
    "I can influence decisions affecting my local area") %>% 
  select(feature_code, 
         local_authority_services_and_performance,
         value)


## ---- eval=FALSE------------------------------------------------------------------------------------------------------------------------------------------------------------
## scotland_sf %>%
##   left_join(influence_decisions,
##             by = ___)


## ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
scotland_influence_sf <- scotland_sf %>% 
  left_join(influence_decisions,
            by = c("lad17cd" = "feature_code"))


## ----plot-scotland-plain, fig.show='hide'-----------------------------------------------------------------------------------------------------------------------------------
scotland_influence_sf %>% 
  ggplot() +
  geom_sf()


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(2,2.8), dpi=175, ref.label="plot-scotland-plain"------------------------------------------------------------------


## ----plot-scotland-choropleth-basic, fig.show='hide', eval=FALSE------------------------------------------------------------------------------------------------------------
## scotland_influence_sf %>%
##   ggplot() +
##   geom_sf(aes(fill = value))


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(3,3), dpi=175-----------------------------------------------------------------------------------------------------
scotland_influence_sf %>% 
  ggplot() +
  geom_sf(aes(fill = value)) +
  theme_gray(base_size = 8)


## ----fig.show='hide', eval=FALSE--------------------------------------------------------------------------------------------------------------------------------------------
## scotland_influence_sf %>%
##   ggplot() +
##   geom_sf(aes(fill = value)) +
##   scale_fill_viridis_c()


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(3,3), dpi=100-----------------------------------------------------------------------------------------------------
gg_choro_scot_influence <- scotland_influence_sf %>% 
  ggplot() +
  geom_sf(aes(fill = value)) +
  scale_fill_viridis_c() +
  theme_gray(base_size = 10)
gg_choro_scot_influence


## ---- eval=FALSE------------------------------------------------------------------------------------------------------------------------------------------------------------
## gg_choro_scot_influence <-
##   scotland_influence_sf %>%
##   ggplot() +
##   geom_sf(
##     aes(fill = value,
##         colour = "No data")) +
##   scale_fill_viridis_c()


## ---- echo=FALSE, fig.dim=c(3,3), dpi=100-----------------------------------------------------------------------------------------------------------------------------------
gg_choro_scot_influence <- scotland_influence_sf %>% 
  ggplot() +
  geom_sf(
    aes(fill = value,
        colour = "No data")) +
  scale_fill_viridis_c()
gg_choro_scot_influence


## ----plot-choro-half-way-there, fig.show='hide'-----------------------------------------------------------------------------------------------------------------------------
gg_choro_scot_influence +
  guides(colour = guide_legend(title = "",
                               override.aes = list(
                                 fill = "gray50"))
         )


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(3,3), dpi=100, ref.label="plot-choro-half-way-there"--------------------------------------------------------------


## ----plot-choro-all-the-way-there, fig.show='hide'--------------------------------------------------------------------------------------------------------------------------
gg_choro_scot_influence <- gg_choro_scot_influence +
  guides(colour = guide_legend(title = "",
                               override.aes = list(
                                 fill = "gray50"))
         ) +
  scale_colour_manual(values = "white") +
  theme_void()
gg_choro_scot_influence


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(4,4), dpi=100, ref.label="plot-choro-all-the-way-there"-----------------------------------------------------------


## ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
library("maps")
scottish_cities_sf <- world.cities %>% 
  filter(name %in% c("Aberdeen", "Edinburgh", "Glasgow"),
         country.etc == "UK") %>% 
  st_as_sf(coords = c("long", "lat"), crs = 4326)
scottish_cities_sf


## ----plot-scotland-choropleth-and-cities, fig.show="hide"-------------------------------------------------------------------------------------------------------------------
gg_choro_scot_influence +
  geom_sf(
    data = scottish_cities_sf) +
  geom_sf_label(
    data = scottish_cities_sf,
    aes(label = name),
    nudge_y = c(0.2, -0.2, 0.2))


## ---- echo=FALSE, message=FALSE, warning=FALSE, fig.dim=c(5,5), dpi=100, ref.label="plot-scotland-choropleth-and-cities"----------------------------------------------------

