library("tidyverse")
library("fivethirtyeight")

bechdel$clean_test


class(fct_recode(bechdel$clean_test, "foo" = "men"))

fct_inorder(bechdel$clean_test, "foo" = "men")

f <- factor(c("b", "b", "a", "c", "c", "c"))
f
fct_inorder(f) %>% class()

bechdel %>%
  ggplot(aes(
    x = budget_2013,
    y = domgross_2013,
    colour = clean_test
  )) +
  geom_point()

bechdel %>%
  mutate(
    clean_test_fct = as.character(clean_test),
    clean_test_fct = fct_relevel(
      clean_test_fct,
      levels(bechdel$clean_test)
    )
  ) %>%
  ggplot(aes(
    x = budget_2013,
    y = domgross_2013,
    colour = clean_test_fct
  )) +
  geom_point()

class(bechdel$clean_test)
