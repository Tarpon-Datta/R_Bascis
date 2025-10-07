my_variance <- function(vec) {
  n <- length(vec)          
  mean_vec <- mean(vec)       # mean of the vector
  sum_sq_diff <- 0            # start with 0, to sum squared differences
  
  for (i in 1:n) {
    sum_sq_diff <- sum_sq_diff + (vec[i] - mean_vec)^2
  }
  
  variance <- sum_sq_diff / (n - 1)  # variance formula
  return(variance)
}

my_variance(c(31, 37, 41, 43))