# (a) Create matrix and access the second row
my_matrix1 <- matrix(c(1,4,9,16,25,36), nrow=2, byrow=TRUE)
my_matrix1
my_matrix1[2, ]

# (b) Create matrix and access the element in the middle
my_matrix2 <- matrix(c(8,0,0,0,8,0,0,0,8), nrow=3, byrow=TRUE)
my_matrix2
my_matrix2[2,2]

# (c) explain the difference between a[1, ] and a[1, , drop =FALSE].
a <- my_matrix1
a[1, ] 
# It extracts the first row
# Returns a vector, not a matrix
# Dimension is dropped automatically

a[1, , drop=FALSE]
# It also extracts the first row
# But returns it as a 1-row matrix
# Keeps the 2D structure remaining

# (d) create a matrix
a_matrix<- matrix(c(1,0,2,0,3,0,4,0,5,0,6,0,7,0,8,0,9,0,10,0,11,0,12,0,13), 
                  nrow = 5, byrow = TRUE)
a_matrix
