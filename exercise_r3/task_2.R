# Demonstrate the interactive debugger using the insertion sort
insertion_sort <- function(vec){
  for(i in 2:length(vec)){
    key <- vec[i]
    j <- i-1
    
    while(j>0 && vec[j]> key){
      vec[j+1]<- vec[j]
      j<- j-1
    }
    vec[j+1]<- key
  }
  return(vec)
}

# starting debug
# debug(insertion_sort)
insertion_sort(c(7, 3, 5, 2, 9, 1))

#n – Next line
#c – Continue until next breakpoint --> [1] 7 3 5 2 9 1
#Q – Quit debugging
# We can also do these using the RStudio's Debug toolbar