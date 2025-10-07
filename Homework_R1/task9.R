#x <- 100:120
#y <- c("one", "two", "three", "four")
#grades <- c(AI = 3, DBM = 1, MATH = 3, SCRIPT = 2, STAT = 4)

#9(a)
x <- 100:120
x[7:15]

#9(b)
x <- 100:120
x[-c(19, 52)]

#9(c): Why does the command x[c(17,-18)] fail?

x <- 100:120
x[c(17,-18)] #Error in x[c(17, -18)] : only 0's may be mixed with negative subscripts

#Because in R, you can’t mix positive and negative indices in one command.
#Positive indices mean “keep these positions,”
#negative ones mean “remove these positions.” just like I remove in 9(b)
#R doesn’t know which rule to follow.

#9(d)
x <- 100:120
x[0] # result integer(0)
# It returns empty vector because R treats 0 as “select nothing.
# In Python, x[0] would return the first element since Python uses 0-based indexing.

#9(e)
grades <- c(AI = 3, DBM = 1, MATH = 3, SCRIPT = 2, STAT = 4)
grades[c("AI", "SCRIPT")]

#9(f)
y <- c("one", "two", "three", "four")
vec <- c(y[1], y[1], y[2], y[3], rep(y[4], 4))
vec
