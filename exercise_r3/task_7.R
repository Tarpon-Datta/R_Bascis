#  (a) 
a <- iris %>%
  arrange(desc(Petal.Width), desc(Petal.Length))
a

# (b) 
b <- iris %>%
  mutate(ratio = Petal.Length / Petal.Width)
b

#  (c) 
c <- starwars %>%
  filter(hair_color %in% c("blond", "brown")) %>%
  select(name, hair_color)
head(c)
tail(c)
#  (d) 
d <- starwars %>%
  filter(hair_color == "n/a") %>%
  pull(is.na(name))
d   # Here I am getting this output.. character(0)
#  (e) 
e <- iris %>%
  group_by(Species) %>%
  summarise(Petal.Length = round(mean(Petal.Length), 2), .groups = "drop")
e
