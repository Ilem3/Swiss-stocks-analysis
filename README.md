# Macroeconomic & Market Drivers of Kuehne + Nagel Stock Returns

An empirical econometric study investigating the sensitivity of **Kuehne + Nagel International AG (`KNIN.SW`)** stock returns to domestic equity market movements (**Swiss Market Index, `^SSMI`**) and global energy price shocks (**Brent Crude Oil Futures, `BZ=F`**) over a five-year horizon (**April 2021 – April 2026**).

---
## Abstract
This project investigates the macroeconomic indicators driving **Kuehne + Nagel** (`KNIN.SW`) stock performance over a five-year period from **April 2021 to April 2026** ($n = 51$ monthly observations). Using **Ordinary Least Squares (OLS)** estimation, we analyze the individual and joint impacts of the **Swiss Market Index (SMI)** and **Brent Crude Oil** returns on the company's financial returns. Due to the presence of heteroskedasticity in financial time series, **heteroskedasticity-robust standard errors (HC1)** were implemented to ensure valid statistical inference.

The empirical results from the Simple Linear Regression reveal that market trends are a highly significant driver: a **1%** increase in the SMI is associated with an approximate **1.025%** increase in Kuehne + Nagel’s returns ($p < 0.001$), explaining **24.81%** of its variance. On the other hand, a standalone oil model shows a slope of **0.018** and possesses no statistical relevance, explaining less than **0.1%** of the variance. When combining both variables into a Multiple Linear Regression (MLR), the SMI coefficient shifts by almost **0.002** (or reflects negligible energy sensitivity) and the overall **Adjusted $R^2$** drops to **0.2168**, confirming that adding energy costs provides no additional explanatory power.

Economically, these findings support Kuehne + Nagel's **asset-light business model**, suggesting that third-party carriers, rather than the logistics firm itself, absorb fuel price volatility. We conclude that while market indices are critical for baseline planning, **75.19%** of the stock’s variance remains unexplained, highlighting the need for further multi-factor modeling.

## Overview & Research Objective

As a global asset-light logistics provider headquartered in Switzerland, Kuehne + Nagel operates at the intersection of international trade volume and transportation fuel costs. This project quantifies the *ceteris paribus* impact of energy price fluctuations on the firm's equity returns while controlling for broader Swiss market risk, grounded in the multiple regression framework of Stock & Watson (*Introduction to Econometrics*).

### Key Questions
1. How strongly do Kuehne + Nagel's monthly returns co-move with the Swiss Market Index (systematic market beta)?
2. Does Brent Crude Oil price volatility exert a statistically significant incremental effect on stock performance once market movements are held constant?
3. Do classical Ordinary Least Squares (OLS) assumptions hold on monthly financial return series, and how do diagnostic corrections affect inference?

---

## Dataset & Variables

Historical monthly adjusted closing prices (accounting for dividends and stock splits) were retrieved from **Yahoo Finance** via `yfinance` from **April 2021 to April 2026** (**51 monthly observations**) and transformed into percentage returns to satisfy stationarity / i.i.d. properties:

| Variable | Role | Ticker | Description |
| :--- | :--- | :--- | :--- |
| $Y_t$ | Dependent Variable | `KNIN.SW` | Monthly return of Kuehne + Nagel International AG |
| $X_{1,t}$ | Market Risk Factor | `^SSMI` | Monthly return of the Swiss Market Index (SMI) |
| $X_{2,t}$ | Energy Cost Factor | `BZ=F` | Monthly return of Brent Crude Oil futures |

---

## Econometric Methodology

### 1. Model Specifications
* **Baseline Simple Linear Regression (SLR):**
  $$Y_t = \beta_0 + \beta_1 X_{1,t} + u_t$$
* **Multiple Linear Regression (MLR):**
  $$Y_t = \beta_0 + \beta_1 X_{1,t} + \beta_2 X_{2,t} + u_t$$

Model performance is compared via **Adjusted $R^2$**, individual two-sided **$t$-tests** ($H_0: \beta_j = 0$ at $\alpha = 0.05$), and a joint **$F$-test** ($H_0: \beta_1 = \beta_2 = 0$).

### 2. OLS Assumptions (LINE) & Diagnostic Checks
To ensure valid statistical inference, the regression residuals undergo full econometric diagnostics:
* **Linearity & Zero Conditional Mean:** Visual inspection of residuals vs. fitted values.
* **Autocorrelation:** **Durbin-Watson** test statistic to detect serial correlation in monthly return residuals.
* **Multicollinearity:** **Variance Inflation Factor (VIF)** to assess collinearity between SMI returns and Brent Crude Oil changes.
* **Heteroskedasticity Detection & Correction:** Residual spread diagnostics followed by heteroskedasticity-consistent robust standard errors (HC) / variance adjustments to ensure reliable $t$-statistics and $p$-values.

---
For further details, refer to the `report.pdf` file
