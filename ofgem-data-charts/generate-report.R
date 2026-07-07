library("tidyverse")

read_csv("data-raw/large-legacy-suppliers-d.csv") |> 
  pull(Category) |> 
  map(~rmarkdown::render(input = "yearly-report.Rmd",
                         params = list(year = .x), output_file = paste0(.x, ".html")))



generate_report <- function(report_year = 2009){
  
  rmarkdown::render(input = "yearly-report.Rmd",
                     params = list(year = report_year), output_file = paste0(report_year, ".html"))
  
}

read_csv("data-raw/large-legacy-suppliers-d.csv") |> 
  pull(Category) |> 
  map(~generate_report(.x))



# {purrr} is a great package!!

1:5 |> 
  map(~paste("This number is:", .x))

1:5 |> 
  map(function(the_number){paste("This number is:", the_number)})

# user-defined functions can be named:
ofgem_theme <- function(){
  theme_void()
}

# anonymous (or pure) anonymous functions aren't named.