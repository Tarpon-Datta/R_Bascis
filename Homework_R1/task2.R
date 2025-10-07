# (a) Get all the indices of the TRUE values.

logic_vec<- c(TRUE, TRUE, FALSE, TRUE, TRUE, FALSE)
which(logic_vec)

#(b) Get the number of TRUE values and the number of FALSE values in the vector.
sum((logic_vec))
length(logic_vec)
length(logic_vec)-sum(logic_vec)

# Explain what the function all() does.

# Answer: function all() checks if all values are true. If even one value...
# finds false whole vector output will be false.

all(logic_vec)

check_all<- c(TRUE,TRUE,TRUE,TRUE)
all(check_all)

# (d) Get all the indices of the FALSE values.
which(!logic_vec)

# (e) For which vectors is the output of the function any()...
# not identical with the negation of the function all() (!all())?

vec_list <- list(
  all_true  = c(TRUE, TRUE, TRUE),
  some_true = c(TRUE, FALSE, TRUE),
  all_false = c(FALSE, FALSE, FALSE)
)


for (name in names(vec_list)) {
  v <- vec_list[[name]]
  cat("\nVector:", name, "\n")
  cat("any(v):", any(v), "\n")
  cat("all(v):", all(v), "\n")
  cat("!all(v):", !all(v), "\n")
}
