quakes_first_row <- quakes[1, ]

dput(quakes_first_row)

quakes_first_2_rows <- quakes[1:2, ]

dput(quakes_first_2_rows)

dput(as_tibble(quakes_first_2_rows))


starwars_rows <- slice(select(starwars, c(name, films)), 1:2)

dput(starwars_rows)
