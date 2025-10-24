# Display first few rows of the dataset
head(mtcars)

# (a) Extract a dataframe that only contains the columns disp and hp.
library(dplyr)
library(tidyverse)

# Using dplyr
df_dplyr_a <- mtcars %>%
  select(disp, hp)

head(df_dplyr_a)

# Using Base R
df_base_a <- mtcars[, c("disp", "hp")]

head(df_base_a)

# (b) Get a dataframe with only the cars that have six cylinders


# Using dplyr
df_dplyr_b <- mtcars %>%
  filter(cyl == 6)
df_dplyr_b

# Using Base R
df_base_b <- mtcars[mtcars$cyl == 6, ]
df_base_b

# (c) Add an additional column to the dataframe.

# Using dplyr
df_dplyr_c <- mtcars %>%
  mutate(power_to_weight = hp / wt)
head(df_dplyr_c)

# Using Base R
df_base_c <- mtcars
df_base_c$power_to_weight <- df_base_c$hp / df_base_c$wt
head(df_base_c)

# (d) Sort the rows by a column 

# Using dplyr
df_dplyr_d <- mtcars %>%
  arrange(desc(hp))
head(df_dplyr_d)

# Using Base R
df_base_d <- mtcars[order(-mtcars$hp), ]
head(df_base_d)

# (e) Access the mean displacement by cylinder

# Using dplyr
df_dplyr_e <- mtcars %>%
  group_by(cyl) %>%
  summarise(mean_disp = mean(disp))
df_dplyr_e

# Using Base R
df_base_e <- aggregate(disp ~ cyl, data = mtcars, FUN = mean)
df_base_e
