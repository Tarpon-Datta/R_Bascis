# (a) What happens when you execute my_list[["a"]] <- NULL?

my_list <- list(a = 7, b = 9)
my_list[["a"]] <- NULL
my_list

# It removes the "a" element from the list.


# (b) A function in R that detects all special values like NA, Inf or NaN?

# yes, 'is.infinite()' function detects all the special value.
x <- c(13, NA, Inf, -Inf, NaN, 8)
is.finite(x)


# (c)
x_ok <- function(x) {!is.null(x) && length(x) == 1 && x > 0}
x_ok
# Evaluates only the first element of each logical vector.
# Used in control flow and scalar logic.

x_ok <- function(x) {!is.null(x) & length(x) == 1 & x > 0}
x_ok
#Evaluates all elements of logical vectors. 
#Used in vectorized comparisons.

# '&&' is better here, reason:
# You're checking scalar conditions: is.null(x), length(x) == 1, x > 0
# && ensures short-circuiting: if is.null(x) is TRUE, 
# it won’t evaluate the rest — avoiding errors
# & could try to evaluate x > 0 even if x is NULL, 
# which may cause a warning or error