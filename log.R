data(mtcars)
mtcars$am <- as.factor(mtcars$am)

model <- glm(am ~ mpg + hp + wt,
             data = mtcars,
             family = binomial)

print(summary(model))

prob <- predict(model, type = "response")

pred <- ifelse(prob > 0.5, 1, 0)

print(table(predicted = pred, actual = mtcars$am))

accuracy <- mean(pred == mtcars$am)

print(paste("Accuracy:", accuracy))

png("Logistic_regression_plot.png",
    width = 800,
    height = 600)

plot(mtcars$mpg,
     as.numeric(mtcars$am) - 1,
     xlab = "Miles per gallon (mpg)",
     ylab = "Transmission (0=auto,1=manual)",
     main = "Logistic Regression Curve",
     pch = 19)

x_vals <- seq(min(mtcars$mpg),
              max(mtcars$mpg),
              length = 100)

y_vals <- predict(model,
                   newdata = data.frame(
                     mpg = x_vals,
                     hp = mean(mtcars$hp),
                     wt = mean(mtcars$wt)
                   ),
                   type = "response")

lines(x_vals, y_vals,
      col = "blue",
      lwd = 3)

dev.off()
