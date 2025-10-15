#(a) Get all odd numbers in vec that are larger than fifty.
vec <- sample(c(1:100, Inf, -Inf, NA),
              size = 100,
              replace = TRUE,
              prob = c(rep(80 / (100 * 102), 102), 20 / 100))

subset <- vec[!is.na(vec) & is.finite(vec) & vec %% 2 == 1 & vec > 50]
subset

# (b) Get the indices of the NAs in vec.
na_indices <- which(is.na(vec))
na_indices

# (c) Get all non-NA values in vec. 
non_na_values <- vec[!is.na(vec)]
non_na_values

# (d) Get each third element.
third_elements <- vec[seq(3, length(vec), by = 3)]
third_elements

# (e) Get all numbers that do not have any duplicates in vec.
unique_values <- vec[!duplicated(vec) & !duplicated(vec, fromLast = TRUE)]
unique_values

# (0) Solve the Task 6(e) from Exercise R2 with the aid of logical indexing.
A <- matrix(sample(1:10, size = 16, replace = TRUE), ncol = 4)
A
# Select rows and columns with odd indices
row_index <- (1:nrow(A)) %% 2 == 1
col_index <- (1:ncol(A)) %% 2 == 1

B <- A[row_index, col_index]
B
