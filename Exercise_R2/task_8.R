your_sum_function <- function(..., na.rm = FALSE) {
  # (a) Save inputs from ellipsis
  inputs <- list(...)
  
  # (b) Check for any character input
  if (any(sapply(inputs, is.character))) {
    return("Not all your inputs are numeric.")
  }
  
  # (c) Convert list to vector
  vec <- unlist(inputs)
  
  # (d) Remove NA values if na.rm is TRUE
  if (na.rm) {
    vec <- vec[!is.na(vec)]
  }
  
  # (e) Calculate the sum manually
  total <- 0
  for (val in vec) {
    if (!is.na(val)) {
      total <- total + val
    }
  }
  
  return(total)
}
your_sum_function(1, 2, "3")

your_sum_function(c(1, 2))

your_sum_function(1, 2)

your_sum_function(1, 2, NA, na.rm = TRUE)
