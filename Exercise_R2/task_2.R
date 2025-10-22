my_list <-
  list(
    "a" = c(1:7),
    "name_of_second_element" = c("This","is","a",
                                 "character","vector","."),
    "a_list" = list(
      c(10:4),
      c(TRUE, FALSE)
    )
  )
# (a) Look at the structure of my_list with str()
str(my_list)

# (b) Access the second element of the list by index and by name.
my_list[[2]]
my_list[["name_of_second_element"]]

# (c) Extract the first element of a within my_list.
my_list[["a"]] [1]

# (d) What datatype will my_list[2] return?
my_list[2]
typeof(my_list[2])

# (e) Extract the FALSE value.
my_list[["a_list"]][[2]]
my_list[["a_list"]][[2]][2]

# (f) access the coefficients of your linear model by name
model <- lm(formula = mpg ~ wt, data = mtcars)
typeof(model)
model$coefficients
