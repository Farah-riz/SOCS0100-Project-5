pacman::p_load(tidyverse, # tidyverse pkgs including purrr
               purrr, # automating 
               xml2L, # parsing XML
               rvest, # parsing HTML
               robotstxt, #checking path is permitted 
               plotly) 
# import libraries
library(rvest)
library(xml2)
library(plotly)
url <- "https://finance.yahoo.com/markets/world-indices/"
paths_allowed(paths=url)

parsed <- read_html(url)

parsed.sub <- html_element(parsed, xpath = '//*[@id="main-content-wrapper"]/section[1]/div[2]/div[1]/div/table')

table.df <- html_table(parsed.sub)   
head(table.df)

yahoo_data <- table.df %>% select(Name, Price, Change)

glimpse(yahoo_data)

yahoo_data <- yahoo_data %>% 
  mutate(
    Price = parse_number(as.character(Price)),
    Change = parse_number(as.character(Change))
  )

yahoo_data <- yahoo_data %>% 
  filter(Name != "MERVAL")

plot_ly(
  yahoo_data,
  x = ~Name,
  y = ~Price,
  color = ~Change,
  type = "bar"
) %>%
  layout(
    title = "stock indicies prices and changes",
    xaxis = list(title = "Index Name"),
    yaxis = list(title = "Price")
  )
