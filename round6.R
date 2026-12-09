library(tidyverse)
iris |>
  summarise(avg_petal = mean(Petal.Length))
#summarises entire table mean petal length
iris |>
  group_by(Species) |>
  summarise(avg_petal = mean(Petal.Length))
#summarises each individual species
iris |>
  group_by(Species) |>
  summarise(
    avg_petal = mean(Petal.Length),
    max_petal = max(Petal.Length),
    count     = n()
  )
#makes a table of species and gives each of the above
iris |>
  group_by(Species) |>
  summarise(prop_long = mean(Petal.Length > 4))
#proportions: >4 gives TRUE/FALSE, and the mean of TRUE/FALSE is the fraction that are TRUE.
iris |>
  mutate(petal_ratio = Petal.Length / Petal.Width)
#adds new column 
species_stats <- iris |>
  group_by(Species) |>
  summarise(avg_petal = mean(Petal.Length))

species_stats
# 1. Average mpg for each number of cylinders
mtcars |>
  summarise(avg_mpg = mean(cyl))
# 2. For each number of cylinders: average hp, max hp, and how many cars
#    (one summarise with three results)
mtcars |>
  summarise(
    avg_hp = mean(hp),
    max_hp = max(hp),
    count     = n()
  )

