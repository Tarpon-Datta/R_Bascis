#10(a)
n <- 7
1:n-1
# it give 0 to 6 output. But my expected output was 1 to 6.
# Actually in R ":" has higher precedence than "-", 
#so R evaluates 1:n first, then subtracts 1 from each element.

#10(b)
10^2-6
# someone expected (10^(2-6)) this kind of calculation.
# R calculate this---> 10^2 = 100 --> 100 - 6 = 94.

#10(c)
-2.3^0.5
#'^' has higher precedence than minus '-'. R interprets as -(2.3^0.5).

#10(d)
x <- 0.1
0 < x < 1 
# output: Error: unexpected '<' in "0 < x <"
# 0 < x < 1 is interpreted as (0 < x) < 1
# (0 < x) → TRUE → coerced to 1 when compared with < 1, then 1 < 1 → FALSE
# Right way in R-->
x <- 0.1
0 < x & x < 1 # output: TRUE

#10(e)
i <- 0.1
i == 0.1      # this gives TRUE output
i <- i + 0.05
i == 0.15     # this gives FALSE output

#Floating-point numbers are not exact in computers.
#0.1 + 0.05 may be stored as 0.15000000000000002 internally.
#So i == 0.15 returns FALSE



