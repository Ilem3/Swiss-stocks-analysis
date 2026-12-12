#setwd()
getwd()

# Source - https://stackoverflow.com/a/29138966
# Posted by Ben, modified by community. See post 'Timeline' for change history
# Retrieved 2026-05-03, License - CC BY-SA 3.0
if (!require(readxl)) install.packages("readxl")# CRAN version
if (!require(sandwich)) install.packages("sandwich")
if (!require(lmtest)) install.packages("lmtest")
if (!require(car)) install.packages("car")
library(readxl)
library(car)
library(sandwich)
library(lmtest)

db = read_excel("Database_Evora.xlsx")
#db = read.csv("Database_Evora.csv", header = TRUE, sep = ";")

# 1. Visualizing distributions via Histograms
par(mfrow=c(1,3))
hist(db$Kuehne_Nagel_Return, 
     main="Kuehne + Nagel Returns", 
     xlab="Monthly Return (%)", 
     col="skyblue", 
     breaks=6, ylim = c(0, 20))
hist(db$SMI_Return, 
     main="SMI (Market) Returns", 
     xlab="Monthly Return (%)", 
     col="salmon", 
     breaks=6, ylim = c(0, 15))
hist(db$Oil_Return, 
     main="Oil (Brent) Returns", 
     xlab="Monthly Return (%)", 
     col="orange", 
     breaks=6, ylim = c(0, 25))
par(mfrow=c(1,1))

# 2. Empirical Moments of the variables
summary_stats <- summary(db[, c("Kuehne_Nagel_Return", "SMI_Return", "Oil_Return")])
print("Empirical Moments of Monthly Returns:")
print(summary_stats)


# 3. Test of LINE assumptions
mlr_model <- lm(Kuehne_Nagel_Return ~ SMI_Return + Oil_Return, data = db)
par(mfrow = c(2, 2)) 
plot(mlr_model) 
par(mfrow = c(1, 1))

# Test for Autocorrelation in Residuals (Durbin-Watson Test)
print("--- Durbin-Watson Test for Autocorrelation ---")
dwtest(mlr_model)

# 3.1 Variance analysis (Homoscedasticity check) and Multicollinearity
#Check with boxplot
db$SMI_Bins <- cut(db$SMI_Return, breaks = 4)
boxplot(Kuehne_Nagel_Return ~ SMI_Bins, 
        data = db,
        main = "Kuehne + Nagel Variance by SMI Return Intervals",
        xlab = "SMI Return Intervals (Market Condition)",
        ylab = "Kuehne + Nagel Monthly Returns",
        col = "lightblue",
        border = "darkblue")
abline(h = 0, col = "black", lty = 2)

db$Oil_Bins <- cut(db$Oil_Return, breaks = 4)
boxplot(Kuehne_Nagel_Return ~ Oil_Bins, 
        data = db,
        main = "Kuehne + Nagel Variance by Oil Return Intervals",
        xlab = "Oil return Intervals",
        ylab = "Kuehne + Nagel Monthly Returns",
        col = "salmon",
        border = "darkred")

abline(h = 0, col = "black", lty = 2)

# Correction of the heteroscedasticity observe
# 3.2 Check for Multicollinearity using the VIF (Variance Inflation Factor)
# Requires the 'car' package which you already use for avPlots
print("--- Variance Inflation Factor (VIF) ---")
vif(mlr_model)


# 4. Analysis and results of the linear regression
# We visualize with a scatter plot
plot(db[, 5:7])
#

#  Simple linear regression
# 4.1, With SMI returns
par(mfrow = c(1,1))
plot(db$SMI_Return, db$Kuehne_Nagel_Return, 
     main="Simple Regression: Kuehne vs SMI", 
     xlab="SMI Returns (Market)", 
     ylab="Kuehne + Nagel Returns")
simple_reg1 <- lm(Kuehne_Nagel_Return ~ SMI_Return, data = db)
abline(simple_reg1, col="red", lwd=2)
round(cor(db$SMI_Return, db$Kuehne_Nagel_Return), digits = 3)
summary(simple_reg1)
robust_simple1 <- coeftest(simple_reg1, vcov = vcovHC(simple_reg1, type = "HC1"))
print(robust_simple1)

# 4.2. With Oil return
plot(db$Oil_Return, db$Kuehne_Nagel_Return, 
     main="Simple Regression: Kuehne vs Oil return", 
     xlab="Oil return", 
     ylab="Kuehne + Nagel Returns")
simple_reg2 <- lm(Kuehne_Nagel_Return ~ Oil_Return, data = db)
abline(simple_reg2, col="red", lwd=2)
round(cor(db$Oil_Return, db$Kuehne_Nagel_Return), digits = 3)
summary(simple_reg2)
robust_simple2 <- coeftest(simple_reg2, vcov = vcovHC(simple_reg2, type = "HC1"))
print(robust_simple2)

# 4.3. With Oil but without the outlier
clean_oil_return <- db$Oil_Return[db$Oil_Return != max(db$Oil_Return)]
# Supprimer la ligne où la date est 2026-04-01
db_cleaned <- db[1:50,]
db_cleaned[50,]
plot(db_cleaned$Oil_Return, db_cleaned$Kuehne_Nagel_Return, 
     main="Simple Regression: Kuehne vs Oil return cleaned", 
     xlab="Oil Returns cleaned", 
     ylab="Kuehne + Nagel Returns")
simple_reg3 <- lm(Kuehne_Nagel_Return ~ Oil_Return, data = db_cleaned)
abline(simple_reg3, col="red", lwd=2)
round(cor(db_cleaned$Oil_Return, db_cleaned$Kuehne_Nagel_Return), digits = 3)
summary(simple_reg3)
robust_simple3 <- coeftest(simple_reg3, vcov = vcovHC(simple_reg3, type = "HC1"))
print(robust_simple3)


# 4.4. Multiple Linear Model
# Formula: Y ~ X1 + X2
multiple_reg <- lm(Kuehne_Nagel_Return ~ SMI_Return + Oil_Return, data = db)
summary(multiple_reg)
# This recalculates the t-tests for SMI and Oil on the MLR model safely
robust_mlr_results <- coeftest(multiple_reg, vcov = vcovHC(multiple_reg, type = "HC1"))
print(robust_mlr_results)
# This recalculates the global F-test for the MLR model safely
robust_f_test <- waldtest(multiple_reg, vcov = vcovHC(multiple_reg, type = "HC1"))
print(robust_f_test)
