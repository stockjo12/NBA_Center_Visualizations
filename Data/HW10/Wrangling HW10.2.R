library(dplyr)

bpw <- read.csv("bpw.csv")
gdp <- read.csv("gdp.csv")
lex <- read.csv("lex.csv")
ma <- read.csv("ma.csv")
pop <- read.csv("pop.csv")
popdens <- read.csv("popdens.csv")

BPW <- bpw |>
  select(country, X2001) |>
  rename(Country = country, "Births per Woman" = X2001)

GDP <- gdp |>
  select(country, X2001) |>
  rename(Country = country, "GDP Per Capita" = X2001)

LEX <- lex |>
  select(country, X2001) |>
  rename(Country = country, "Life Expectancy" = X2001)

MA <- ma |>
  select(country, X2001) |>
  rename(Country = country, "Median Age" = X2001)

Pop <- pop |>
  select(country, X2001) |>
  rename(Country = country, "Population" = X2001)

PopDens <- popdens |>
  select(country, X2001) |>
  rename(Country = country, "Population Density" = X2001)

Data_2001 <- BPW |>
  full_join(GDP, by = "Country") |>
  full_join(LEX, by = "Country") |>
  full_join(MA, by = "Country") |>
  full_join(Pop, by = "Country") |>
  full_join(PopDens, by = "Country")

write.csv(Data_2001, "Data_2001.csv", row.names = FALSE)
