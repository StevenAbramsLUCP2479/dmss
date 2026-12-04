# Add the values x, y and z
add_values <- function(x = 1, y = 2, z = 3) {
  result <- x + y + z
  return(result)
}

add_values_vec <- function(vec){
  result <- sum(vec)
  return(result)
}

# Calculate the average of three numbers
avg <- function(xx, yy, zz) {
  print(add_values(xx, yy, zz) / 3)
}

# Summary statistics
summary_fun <- function(dat = data.frame(age = c(1,2,4))){
  x <- dat[,1]
  
  n <- length(x)
  n_e <- length(x[!is.na(x)])
  mean_x <- mean(x, na.rm = T)
  median_x <- median(x, na.rm = T)
  sd_x <- sd(x, na.rm = T)
  
  return(list(n = n, eff_ss = n_e, 
              mean = mean_x, 
              median = median_x, 
              SD = sd_x))
}

# Summary function for all variables in a dataframe
summary_dataframe_fun <- function(dat = data.frame(age = c(1,2,4)), 
                                  plot_id = NULL, plots = FALSE,
                                  plot_type = "histogram"){
  J <- ncol(dat)
  
  n_vec <- vector(length = J)
  n_e_vec <- vector(length = J)
  mean_x_vec <- vector(length = J)
  median_x_vec <- vector(length = J)
  sd_x_vec <- vector(length = J)
  
  for(j in 1:J){
    x <- dat[,j]
    
    n_vec[j] <- length(x)
    n_e_vec[j] <- length(x[!is.na(x)])
    mean_x_vec[j] <- mean(x, na.rm = T)
    median_x_vec[j] <- median(x, na.rm = T)
    sd_x_vec[j] <- sd(x, na.rm = T)
  }
  
  if (plots == TRUE){
    if (!is.null(plot_id)){
      if (plot_type == "histogram"){
        hist(dat[,plot_id], xlab = names(dat)[plot_id],
             ylab = "Frequency (absolute)", freq = TRUE,
             col = "orange", xlim = c(min(dat[,plot_id]),
                                      max(dat[,plot_id])),
             main = "Histogram")    
      }
      if (plot_type == "boxplot"){
        boxplot(dat[,plot_id], ylab = names(dat)[plot_id],
             col = "pink", 
             main = "Boxplot")    
      }
    }
  }
  
  return(list(n = n_vec, eff_ss = n_e_vec, 
              mean = mean_x_vec, 
              median = median_x_vec, 
              SD = sd_x_vec))
}




