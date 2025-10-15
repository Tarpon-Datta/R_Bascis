#Working code

number <- 10

if(number %% 3 == 0 && number %% 5 == 0){
  print('fizzbuzz')
}else if(number %% 3 == 0){
  print('fizz')
}else if(number %% 3 == 0 ){
  print('buzz')
}else{
  print(number)
}

# Function code
fizzbuzz <- function(number){
  if(number %% 3 == 0 && number %% 5 == 0){
    print('fizzbuzz')
  }else if(number %% 3 == 0){
    print('fizz')
  }else if(number %% 3 == 0 ){
    print('buzz')
  }else{
    print(number)
  }
  
}
number<-30