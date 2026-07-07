library("tidyverse")

# %>% is the tidyverse pipe, or it's called the magrittr pipe.
rep("Hello World", 5)

"Hello World" %>%
  rep(5)

starwars %>%
  select(name, height, films) %>%
  filter(height > 180) %>%
  slice(1:5)

slice(filter(select(starwars, name, height, films), height > 180),
      1:5)

"cool string" %>%
  paste("here", ., "and another here", .)

# But then. R gained a native pipe in 4.0

"Hello World" |>
  rep(5) 

# YOU DO NEED TO BE HAPPY READING THE PIPE. No way round it.

## Assignments!

starwars_tall <- starwars %>%
  select(name, height, films) %>%
  filter(height > 180) %>%
  slice(1:5)

## Max length
## More than 10 pipes is spaghetti code!

## Semantically linked pipe chains

data_clean <- data_fake |> 
  clean_data() |>
  clean_more_data() |>
  clean_yet_more()

data_normalised <- data_clean |> 
  normalise_data() |> 
  normalise_more()

## if you want to show off....

"Hello world" |> 
  # rep(5) |>
  identity()












