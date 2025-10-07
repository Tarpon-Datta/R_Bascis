# 8(a): In R, vector index must be positive integers. But "nums" runs 
# from -1 to 1 in steps of 0.01

# Correct Code:
nums <- seq(-1, 1, by = 0.01)
ans <- rep(0, length(nums))
for (i in seq_along(nums)) {
  ans[i] <- nums[i]^2
}
ans

# 8(b)
nam <- c(4, 7)
vec <- rep(0, length(nam))
names(vec) <- nam
for(i in nam) {
  vec[i] <- 31
}
vec

# Expected output:
# 4  7
# 31 31

# output we got :
# 4  7
# 0  0 NA 31 NA NA 31

# reason : when we pass numeric values to names() function 
# it convert the numeric to character string.
# we got  names(vec) as ["4", "7"] but the nam vector still are in datatype numeric
# then in the code snippet you are actually trying to  put 31 into 4th and 7th 
# position of array that's why we getting output vector 0  0 NA 31 NA NA 31

# 8(c) How many iterations do you expect?
  for (i in 1:6) {
    print(paste0("i is ", i, "."))
    i <- i + 2
    print(paste0("i is ", i, "."))
  }
# As The loop will run 6 times, once for each value in 1:6.
# This may get 6 iteration.
