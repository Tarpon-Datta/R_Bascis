fizzbuzz <- function(num) {
  result <- as.list(num)
  
  result[num %% 3 == 0] <- "fizz"
  result[num %% 5 == 0] <- "buzz"
  result[num %% 15 == 0] <- "fizzbuzz"
  
  return(result)
}

fizzbuzz(1:20)