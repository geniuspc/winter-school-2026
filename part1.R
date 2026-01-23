rm(list = ls())

library(tidyverse)
library(here)
path <- here("data", "SAFI_clean.csv")
interviews <- read_csv(path, na = "NULL")
view(interviews)
class(interviews)
floor_types = c("earth","cement", "cement", "earth")
as.numeric(floor_types)
respondent_floor_type <- factor(c("earth", "cement", "cement", "earth"))

levels(respondent_floor_type)

nlevels(respondent_floor_type)
as.numeric(respondent_floor_type)
respondent_floor_type <- fct_recode(respondent_floor_type, brick = "cement")
respondent_floor_type

respondent_floor_type_ordered <- factor(respondent_floor_type,
                                        ordered = TRUE)
respondent_floor_type_ordered
## create a vector from the data frame column "memb_assoc"
memb_assoc <- interviews$memb_assoc

## convert it into a factor
memb_assoc <- as.factor(memb_assoc)

## let's see what it looks like
memb_assoc

plot(memb_assoc)
library(lattice)
