g <- function(x){
  x <- x^2
  # stop("An error occurred.")
  x <- x + 7
  return(x)
}
f <- function(a,k){
  for (i in c(1:k)){
    a <- a + i
  }
  y <- g(a)
  return(y)
}
# (a) Show how to enter the debugging mode.
debug(f)
f(3,7)
debug(g)
g(13)
# Use debug() to enter the debugging mode
# R will enter the browser and let you inspect each step.

# (b) Show how to step through the code line by line.
# After using the debug() function, R will enter in the console mentioned Browse[1]>
# There via next button--> execute next line of code.
# If I click right side of the next button, R step into the current function call.
# By clicking the continue, R continue execution until the next breakpoint is encountered.
# By clicking the stop R will stop the debugging mode.

# (c) Show how to leave the debugging mode.
undebug(f)
undebug(g)
# browser() pauses execution, but to stop debugging we use Q or the Stop button.
g <- function(x){
  browser() 
  x <- x^2
  # stop("An error occurred.")
  x <- x + 7
  return(x)
}
f <- function(a,k){
  # browser()  ---> Pauses here
  for (i in c(1:k)){
    a <- a + i
  }
  y <- g(a)
  return(y)
}
# (d) Show how to set a breakpoint
# Uncomment the stop() line in g() to trigger an error

g <- function(x){
  x <- x^2
  stop("An error occurred.")  # This line causes an error
  x <- x + 7
  return(x)
}
# then insert browser() where you want execution to pause

g <- function(x){
  x <- x^2
  browser()  # Pauses here before the error
  stop("An error occurred.")
  x <- x + 7
  return(x)
}

# alnatively, we can click to the left of the line number to set a red dot (breakpoint)
# Use “Source with Debugging” or call the function normally if debug() is set
# After the error is triggered, type traceback() to view the call stack.
trace()