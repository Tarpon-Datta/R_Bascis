# (a) Investigate the difference between the three commands

#list(1:4)
list(1:4)
str(list(1:4))
# This creates a list with one element. That element is a vector c(1, 2, 3, 4).

#as.list(1:4)
as.list(1:4)
str(as.list(1:4))
# It creates a list with 4 distinct numeric elements.

#list(1,2,3,4)
list(1,2,3,4)
str(list(1,2,3,4))
# This also creates a list with 4 distinct numeric elements.

# (b) Create a list that contains two other lists, which each contain arbitrary vectors
list1 <- list(a = c(10, 14, 4, 7), b = c(9.2, 13.8, 7.4, 23.1))
list2 <- list(x = c("Banana", "Mango", "Olive"), y = c("Cabbage", "Potato"))

combo_list <- list(list1=list1, list2=list2)
combo_list
str(combo_list)

# str(as.combo_list)

# (c) Create an arbitrary list that contains named and unnamed elements
mixed_list <- list(
  "Hello",              # unnamed character element
  numbers = c(1:5),     # named numeric vector
  TRUE,                 # unnamed logical element
  letters = c("A", "B", "C")
)

# structure of the list
str(mixed_list)
