library("tidyverse")

gss_cat |> 
  filter(tvhours > 0) |> 
  count(marital, partyid) |> 
  ggplot() +
  aes(x = n,
      y = marital,
      fill = partyid) +
  geom_col()

gss_cat |> 
  filter(tvhours > 0) |> 
  count(marital, partyid) |> 
  ggplot(aes(x = n,
             y = marital,
             fill = partyid)) +
  geom_col()

gss_cat |> 
  filter(tvhours > 0) |> 
  count(marital, partyid) |> 
  ggplot() +
  aes(x = n,
      y = marital,
      fill = partyid) +
  geom_col(position = position_dodge())

gss_cat |> 
  filter(tvhours > 0) |> 
  count(marital, partyid) |> 
  ggplot() +
  aes(x = n,
      y = marital,
      fill = partyid) +
  geom_col(position = "fill") +
  scale_x_continuous(label = scales::label_percent())
