#(a)--> length() as my_length() : Counts how many values a vector has

my_length <- function(vec_values){ 
  count <- 0
  for(value in vec_values){
    count <- count + 1
  }
  return(count)
}

my_length(c(7, 11, 13 , 17))

#(b)--> mean() as my_mean() : Average of all values

my_mean <- function(vec_values){
  total_sum <- 0
  for(value in vec_values){
    total_sum <- total_sum + value
  }
  return(total_sum/my_length(vec_values))
}
my_mean(c(19,23,29,31))