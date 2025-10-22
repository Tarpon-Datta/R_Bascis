# (a) creates a sorted vector with unique entries.
# Create a list of five different of these vectors.

library(purrr)
sorted_list <- map(1:5, ~ sort(sample(50, 30, replace = FALSE)))
sorted_list

# (b) Create a list of five matrices like the matrix below with different values of k.
k_values <- c(10, 15, 20, 25, 30)
matrix_list <- map(k_values, ~ .x * diag(3)) # list of diagonal matrices
matrix_list

# (c) Use Keep function to keep only vectors with mean > 25

keep_list <- keep(sorted_list, ~ mean(.x) > 25)
keep_list
