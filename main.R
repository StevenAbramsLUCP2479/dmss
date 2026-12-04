# Source the core.R file
source("core.R")

# Use the declared functions
add_values(1,3,5)
add_values()

avg(1,32,55)

output = summary_fun(x = c(3,10,5,7))
output$eff_ss
output$median

# Applying the standard summary function for the first variable in dat
output = summary_fun(dat = data.frame(pat_id = 1:5,
                                      age = c(30,20,50,79,NA), 
                                      bmi = c(22,18,17,25,NA)))
output$eff_ss

# Applying the summary function to all variables in dat
set.seed(1345)
output = summary_dataframe_fun(dat = data.frame(pat_id = 1:100,
                                      age = rnorm(100, mean = 50, sd = 6), 
                                      bmi = rnorm(100, mean = 20, sd = 2),
                                      length_cm = rnorm(100, mean = 180, sd = 10)),
                               plot_id = 4, plots = TRUE, plot_type = "boxplot")
output$mean