# Tesla Deliveries Data Statistical Analysis and Prediction

## 1. Project Overview

This project investigates Tesla's vehicle delivery patterns across different geographical regions and develops a machine learning model to predict estimated vehicle deliveries.

The analysis consists of two main components:

1. **Statistical Analysis:** Apply One-Way ANOVA and Tukey's HSD post-hoc test to investigate whether average monthly vehicle deliveries differ significantly across four geographical regions.
2. **Predictive Modeling:** Develop a Random Forest Regression model to estimate vehicle deliveries based on production, pricing, battery specifications, vehicle range, and other relevant features.

The project combines statistical inference and machine learning to explore regional delivery patterns and predict vehicle demand.

## 2. Dataset

- **Source:** [Kaggle – Tesla Dataset](https://www.kaggle.com/datasets/zubairdhuddi/tesla-dataset/data)
- **Time Period:** 2015–2025
- **Temporal Coverage:** 11 years, 12 months per year
- **Dataset Size:** 2,640 observations

### Geographical Regions

- Asia
- North America
- Europe
- Middle East

### Vehicle Models

- Model S
- Model 3
- Model X
- Model Y
- Cybertruck

### Key Variables

| Variable | Description |
|---|---|
| Year | Observation year |
| Month | Observation month |
| Estimated_Deliveries | Estimated vehicle deliveries |
| Production_Units | Production volume |
| Avg_Price_USD | Average vehicle price |
| Battery_Capacity_kWh | Battery capacity |
| Range_km | Vehicle driving range |
| CO2_Saved_tons | Estimated CO2 savings |
| Region | Geographical region |
| Model | Tesla vehicle model |

The dataset combines interpolated monthly data, official quarterly data, and estimated regional data.

## 3. Methodology

### Part I: Statistical Analysis – One-Way ANOVA

**Research Question:**

Does geographical region significantly affect Tesla's average monthly vehicle deliveries?

#### Step 1: Data Preparation

- Filter observations from 2022 to 2024.
- Aggregate the estimated deliveries of all five vehicle models by region, year, and month.
- Randomly select nine months for each geographical region.

#### Step 2: Assumption Testing

Before conducting ANOVA, evaluate the statistical assumptions:

- **Normality:** Shapiro-Wilk test on ANOVA residuals.
- **Homogeneity of Variance:** Levene's test across the four regional groups.

#### Step 3: One-Way ANOVA

Conduct One-Way ANOVA to examine whether the mean monthly deliveries differ significantly among the four geographical regions.

#### Step 4: Post-hoc Analysis

Apply Tukey's Honestly Significant Difference (HSD) test to perform pairwise comparisons between regions.

#### Statistical Conclusion

The analysis indicates no statistically significant difference in average monthly deliveries among the four geographical regions.

This suggests that, within the sampled observations and analysis period, geographical region does not show a statistically significant effect on average monthly deliveries.

### Part II: Predictive Modeling – Random Forest Regression

**Objective:** Predict Tesla's estimated vehicle deliveries using numerical and categorical features.

#### Step 1: Feature Selection

Selected numerical features:

- Production_Units
- Avg_Price_USD
- Battery_Capacity_kWh
- Range_km
- CO2_Saved_tons

Selected categorical features:

- Region
- Model

**Target Variable:**

`Estimated_Deliveries`

#### Step 2: Data Preprocessing

Apply One-Hot Encoding to categorical variables using `pandas.get_dummies()` to transform region and vehicle model information into binary features.

#### Step 3: Model Training

Split the dataset into:

- Training Set: 80%
- Testing Set: 20%

Implement Random Forest Regression using Scikit-learn.

Model configuration:

| Parameter | Value |
|---|---|
| n_estimators | 100 |
| max_depth | None |
| min_samples_split | 2 |
| min_samples_leaf | 1 |
| bootstrap | True |
| random_state | 42 |

#### Step 4: Model Evaluation

Evaluate predictive performance using:

- Root Mean Squared Error (RMSE)
- Mean Absolute Error (MAE)
- R-squared (R²)

## 4. Experimental Results

### Random Forest Regression Performance

| Evaluation Metric | Result |
|---|---:|
| RMSE | 384 |
| MAE | 296 |
| R² | 0.99 |

The Random Forest model achieves an R² of 0.99, demonstrating a strong fit to the test data.

The actual-versus-predicted scatter plot is used to visualize the agreement between estimated and predicted vehicle deliveries.

## 5. Technologies & Tools

**Programming Languages:**
- Python
- R

**Python Libraries:**
- Pandas
- NumPy
- Matplotlib
- Scikit-learn

**R Libraries:**
- dplyr
- car

**Statistical Methods:**
- One-Way ANOVA
- Shapiro-Wilk Normality Test
- Levene's Test
- Tukey's HSD Test

**Machine Learning:**
- Random Forest Regression
- One-Hot Encoding
- Regression Model Evaluation

