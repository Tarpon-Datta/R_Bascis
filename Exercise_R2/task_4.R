# (a) explain the difference between A*B and A%*%B
A <- matrix(c(1:4), nrow = 2, byrow = TRUE)
B <- matrix(c(5:8), nrow = 2, byrow = TRUE)
A
B
A*B     # here result is calculated (1×5, 2×6, 3×7, 4×8) like this

A %*% B # here is calculated like this (1×5 + 2×7) = 19, (1×6 + 2×8) = 22

#bonus
A <- diag(3)
B <- diag(3)
A*B
A%*%B

mul<-A * B
mat_mul<-A %*% B
all.equal(mul,mat_mul)
# ---------------------------------------------------------------------------

# (b) Demonstrate for two matrices of your choice: (A·B)⊤=B⊤·A⊤

AB <- A %*% B  # Matrix multiplication

# Transpose them
transpose_AB <- t(AB)

# Transpose of B and A
Bt <- t(B)
At <- t(A)

# transposed matrices in reverse order
Bt_At <- Bt %*% At

# Compare both results
all.equal(transpose_AB, Bt_At)

#----------------------------------------------------------------------------

# (c) solve the linear system of equation
#3x + 4y = 7
#2x + 2y = 3

A <- matrix(c(3, 4, 2, 2), nrow = 2, byrow = TRUE)
B <- c(A,B)
solution <- solve(A,B)
solution

#----------------------------------------------------------------------------

# (d) Implement a function that calculates the trace of a matrix
trace_matrix <- function(mat) {
  sum(diag(mat))
}

mat <- matrix(c(4, 3, 7, 4, 7, 3, 7, 4, 3), nrow = 3, byrow = TRUE)

mat
trace_matrix(mat)



