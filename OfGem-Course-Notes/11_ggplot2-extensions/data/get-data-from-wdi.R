library("tidyverse")
library("WDI")
library("countrycode")



wdi_secondary_school_pupils <- WDI(indicator = "SE.SEC.ENRL.GC", start = 2008, end = 2008) %>%
  as_tibble()

valid_countries <- codelist %>%
  as_tibble() %>%
  select(country.name.en, iso2c, continent)

wdi_secondary_school_pupils %>%
  filter(iso2c %in% valid_countries$iso2c)


valid_countries %>%
  left_join(wdi_secondary_school_pupils, by = c("iso2c")) %>%
  filter(!is.na(country)) %>%
  select(-country) %>%
  rename(pupils_in_secondary_education = SE.SEC.ENRL.GC) %>%
  select(iso2c, country.name.en, continent, everything()) %>%
  write_csv("data/wdi-pupils-in-secondary-education.csv")
