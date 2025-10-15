# (a)
x <- (5:17)^2
x

#(b)
harmonic_sum <- function(n) {
  sum(1 / (1:n))
}
harmonic_sum(333)

# (c)
dot_prod <- function(vec1, vec2) {
  stopifnot(length(vec1) == length(vec2))
  sum(vec1 * vec2)
}
dot_prod(c(1:7), c(-1:-7))

# (d)
is_vowel <- letters %in% c("a", "e", "i", "o", "u")
is_vowel
