library(e1071)
data(iris)
set.seed(123)


si = sample(1:nrow(iris), 0.7 * nrow(iris))
tr = iris[si, ]
td = iris[-si, ]


model = svm(Species ~ ., data = tr, kernel = "linear")

pd = predict(model, td)

con = table(predicted = pd, actual = td$Species)
acc = sum(diag(con)) / sum(con)

cat("Confusion Matrix:\n")
print(con)
cat("\nAccuracy: ", acc, "\n\n")


iris_sb = iris[, c("Sepal.Length", "Sepal.Width", "Species")]


model_sb = svm(Species ~ ., data = iris_sb, kernel = "linear")


png("svm.png")
plot(model_sb, iris_sb, main = "SVM Decision Boundary", col = c("red", "green", "blue"))
dev.off()


pd_sb = predict(model_sb, iris_sb)

png("Predict.png")
plot(iris_sb$Sepal.Length, iris_sb$Sepal.Width, 
     col = as.numeric(pd_sb), pch = 19, 
     xlab = "Length", ylab = "Width", main = "Prediction Scatter Plot")


legend("topright", legend = levels(iris_sb$Species), col = 1:3, pch = 19)
dev.off()


con_sb = table(predict(model_sb, iris_sb), iris_sb$Species)

png("CM.png")
# Fixed function names to heatmap() and heat.colors()
heatmap(as.matrix(con_sb), col = heat.colors(256), main = "Confusion Matrix Heatmap")
dev.off()


