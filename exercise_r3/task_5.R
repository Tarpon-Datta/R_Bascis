# Explain how grouping can affect calculations

# Create the dataset
data <- tibble(
  x = 1:9,
  group = rep(c("a", "b", "c"), each = 3)
)
data

# What is the difference between x_mean in both cases?
# ---- Without grouping ----
library(dplyr)
data_no_group <- data %>%
  mutate(x_mean = mean(x))

data_no_group

# ---- With grouping ----
data_with_group <- data %>%
  group_by(group) %>%
  mutate(x_mean = mean(x))

data_with_group

# Without grouping--> one overall mean for all data, with grouping--> separate mean calculated per group.
# Grouping affects calculation.

# What is the difference between y in both cases?

# ---- Without grouping ----
data_y_no_group <- data %>%
  mutate(y = x + 2)

data_y_no_group

# ---- With grouping ----
data_y_with_group <- data %>%
  group_by(group) %>%
  mutate(y = x + 2)

data_y_with_group

# Grouping has no changes here.