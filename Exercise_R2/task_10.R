insertion_sort<- function(vec){
  n<- length(vec)
  
  for(i in 2:n){
    current <- vec[i]
    j<- i-1
    
    while(j>0 && vec[j]> current){
      vec[j+1] <- vec[j]
      j<- j-1
    }
    vec[j+1]<- current
    print(vec)
  }
  return(vec)
}

x<- c(5, 1, 7, 10, 4, 9)
sorted_x <- insertion_sort(x)
