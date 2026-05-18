data <- c(10,20,30,40,50)
mode_func <- function(x){
unique_x <- unique(x)
unique_x[which.max(tabulate(match(x,unique_x)))]
}
cat("data",data,"\n")
cat("mean",mean(data),"\n")
cat("mode",mode_func(data),"\n")
cat("sd",sd(data),"\n")
cat("variance",var(data),"\n")
