# (a) c(4.5, 5.25, 6, ..., 12)
seq(from=4.5, to=12, by=0.75)

# (b) c(17, 16, 15, 14, ..., 7)
seq(from=17, to=7, by=-1)

# (c) c(-7, -8, -9, ..., -50)
seq(from=-7, to=-50, by=-1)

# Create a sequence that divides the interval [0, 10] into 50 equal parts.
seq(from=0, to=10, length.out=50)

# (e) c(6, 8, 17, 6, 8, 17, 6, 8, 17)
rep(c(6,8,17), time=3)

# (f) c(6, 6, 6, 8, 8, 8, 17, 17, 17)
rep(c(6,8,17), each=3)
