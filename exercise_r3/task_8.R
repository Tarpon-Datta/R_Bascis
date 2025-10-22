# (a) Create a function time_to_minutes() and apply it

library(nycflights13)
library(dplyr)
time_to_minutes <- function(time){
  hour <- time %/% 100          
  minute <- time %% 100         
  total_minutes <- hour * 60 + minute
  return(total_minutes)
}

flights <- flights %>%
  mutate(
    dep_time_min = time_to_minutes(dep_time),
    sched_dep_time_min = time_to_minutes(sched_dep_time)
  )
flights %>%
  select(dep_time, dep_time_min, sched_dep_time, sched_dep_time_min) %>%
  head()

# (b) For each destination, compute the total minutes of delay.
delay_by_dest <- flights %>%
  group_by(dest) %>%
  summarise(total_delay_min = sum(dep_delay, na.rm = TRUE)) %>%
  arrange(desc(total_delay_min))

delay_by_dest

# (c) Find the carrier with the worst average delay.
worst_carrier <- flights %>%
  group_by(carrier) %>%
  summarise(
    avg_arr_delay = mean(arr_delay, na.rm = TRUE),
    n_flights = n(),
    .groups = "drop"
  ) %>%
  arrange(desc(avg_arr_delay)) %>%
  left_join(airlines, by = "carrier")  # to attach carrier names

worst_carrier

# (d) Find the time of day (hour) you should fly to avoid delays as much as possible.
delay_by_hour <- flights %>%
  mutate(hour = dep_time %/% 100) %>%   # extract hour
  group_by(hour) %>%
  summarise(avg_delay = mean(dep_delay, na.rm = TRUE)) %>%
  arrange(avg_delay)

delay_by_hour




