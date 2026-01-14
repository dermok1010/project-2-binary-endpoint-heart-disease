


# Inspect data
setwd("/home/dermot.kelly/Dermot_analysis/biostats/project_2_cleveland_heart/")

library(readr)
library(dplyr)

heart_raw <- read_csv(
  file = "data/processed.cleveland.data",
  col_names = FALSE,
  show_col_types = FALSE
)

dim(heart_raw)

heart_names <- readLines("data/heart-disease.names")

# Look at the first few lines
head(heart_names, 20)
print(heart_names)


colnames(heart_raw) <- c(
  "age",
  "sex",
  "cp",
  "trestbps",
  "chol",
  "fbs",
  "restecg",
  "thalach",
  "exang",
  "oldpeak",
  "slope",
  "ca",
  "thal",
  "hd"
)

str(heart_raw)
head(heart_raw)


heart <- heart_raw %>%
  mutate(across(where(is.character), ~ na_if(.x, "?"))) %>%  # only character cols
  mutate(across(where(is.character), as.numeric)) %>%        # convert ca/thal to numeric
  mutate(across(everything(), ~ na_if(.x, -9)))              # handle -9 missing if present

str(heart)
sapply(heart, function(x) sum(is.na(x)))

heart <- heart %>%
  mutate(heart_disease = ifelse(hd == 0, 0, 1))


table(heart$hd)
table(heart$heart_disease)
prop.table(table(heart$heart_disease))


