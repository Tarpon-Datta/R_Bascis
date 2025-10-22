# (a)  Create n random points in [0,1] × [0,1]
approx_pi <- function(n) {
  x <- runif(n)
  y <- runif(n)
  
  # Calculate distance from origin and count points inside quarter circle
  inside <- (x^2 + y^2) <= 1
  
  # Estimate π using the ratio of points inside the quarter circle
  pi_estimate <- 4 * sum(inside) / n
  
  return(pi_estimate)
}
approx_pi(333333)

# (b) Determine the number of red & blue points
count_points <- function(n) {
  x <- runif(n)
  y <- runif(n)
  
  distance_squared <- x^2 + y^2

  red_count <- sum(distance_squared <= 1)
  blue_count <- sum(distance_squared > 1)

  list(                                            # here the list is return the function
    red_points = red_count,
    blue_points = blue_count
  )
}
count_points(71113)

# (c)....
library(purrr)
library(tibble)
library(ggplot2)

# Define a function to estimate π using Monte Carlo
estimate_pi <- function(n) {
  x <- runif(n)
  y <- runif(n)
  red <- sum(x^2 + y^2 <= 1)
  return(4 * red / n)
}

# Run simulations for increasing values of n
n_values <- seq(100, 10000, by = 100)
n_values
pi_estimates <- map_dbl(n_values, estimate_pi)
pi_estimates
# Create a tibble for plotting
data <- tibble(n = n_values, pi_estimate = pi_estimates)
data
# Visualize convergence to π
ggplot(data, aes(x = n, y = pi_estimate)) +
  geom_point(color = "blue", alpha = 1) +
  geom_hline(yintercept = pi, color = "red", linetype = "dashed") +
  labs(title = "Monte Carlo Estimation of π",
       x = "Number of Points (n)",
       y = "Estimated π")

 
