library(dplyr)
library(forcats)

# Numeric vector
sizes <- sample(150:196, size = 100, replace = TRUE)
sizes

#Create a factor using cut()
size_factor <- cut(sizes,
                   breaks = 3,          
                   labels = FALSE) 
size_factor

#Rename levels
size_factor <- factor(size_factor) %>%
  fct_recode(
    small = "1",
    average = "2",
    large = "3"
  )
size_factor


table(size_factor)
