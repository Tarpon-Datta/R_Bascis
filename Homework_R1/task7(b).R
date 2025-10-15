#7(b)

c("Hi", TRUE, 47) 
# output: "Hi"   "TRUE" "47"
# Reason: it converts everything in to character string 
# since it is in the highest position in the hierarchy.

c(TRUE, 5)  # output: 1 5
c(FALSE, 5) # output: 0 5
# Reason: In R, TRUE and FALSE Logical turn into numeric 1 and 0.

c(TRUE, "yes")
c(FALSE, "no")
c(59, "Banana")
# The reason is same. Everything is forced to a character.
