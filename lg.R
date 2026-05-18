data(mtcars)

# Convert output column into factor
mtcars$am <- as.factor(mtcars$am)

# Create logistic regression model
model <- glm(am ~ mpg + hp + wt,
             data = mtcars,
             family = binomial)

# Display model summary
summary(model)

# Predict values
prob <- predict(model, type = "response")

# Convert probability into 0 or 1
pred <- ifelse(prob > 0.5, 1, 0)

# Confusion matrix
table(pred, mtcars$am)

# Accuracy
mean(pred == mtcars$am)

# Plot graph
plot(mtcars$mpg,
     as.numeric(mtcars$am)-1,
     xlab = "mpg",
     ylab = "am",
     main = "Logistic Regression",
     pch = 19)

# Logistic curve
curve(predict(model,
      data.frame(mpg = x,
                 hp = mean(mtcars$hp),
                 wt = mean(mtcars$wt)),
      type = "response"),
      add = TRUE,
      col = "blue",
      lwd = 3)
