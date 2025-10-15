# (a) Define infix function
`%divisible_by%` <- function(x, y) {
  if (y == 0) {
    stop("Cannot divide by zero")
  }
  x %% y == 0
}
9 %divisible_by% 3
20 %divisible_by% 6
25 %divisible_by% 5
 
# (b)
# The %in% operator in R is used to test membership.
# It checks whether elements of one vector are present in another.
c(2, 4) %in% c(1, 2, 3, 4, 5)

# create an %notin% operator

`%notin%` <- function(x, table) {
  !(x %in% table)
}

2 %notin% c(4, 3, 1)
c("Grapes", "banana") %notin% c("papaya", "cherry")
