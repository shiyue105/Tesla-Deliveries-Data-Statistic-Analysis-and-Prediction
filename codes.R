library(dplyr)
library(car)

set.seed(123) 

## 1. Read data
sales_data <- read.csv("C:/Users/HP/Desktop/tesla_deliveries_dataset_2015_2025.csv")

sales_data <- sales_data %>%
  mutate(
    Region = as.factor(Region),
    Estimated_Deliveries = as.numeric(Estimated_Deliveries),
    Month = as.integer(Month),
    Year = as.integer(Year)
  )

## 2. Filter 2022–2024
sales_3years <- sales_data %>%
  filter(Year %in% 2022:2024)

## 3. Compute monthly total deliveries (all models) by region
region_monthly_all <- sales_3years %>%
  group_by(Region, Year, Month) %>%
  summarise(
    Total_Sales = sum(Estimated_Deliveries, na.rm = TRUE),
    .groups = "drop"
  )

## 4. Randomly sample 9 months for each region
region_monthly_sampled <- region_monthly_all %>%
  group_by(Region) %>%
  slice_sample(n = 9) %>%
  ungroup()

## 5. Output sampled months for each region
sampled_months <- region_monthly_sampled %>%
  arrange(Region, Year, Month) %>%
  select(Region, Year, Month)

print("Randomly sampled months for each region:")
print(sampled_months)

## 6. Boxplot
boxplot(
  Total_Sales ~ Region,
  data = region_monthly_sampled,
  main = "Box-plot：Monthly Deliveries by Region",
  xlab = "Region",
  ylab = "Monthly Deliveries",
  col = rainbow(length(unique(region_monthly_sampled$Region)))
)

## 7. Normality test (residuals)
residuals_anova <- residuals(anova_model)
shapiro_result <- shapiro.test(residuals_anova)
print("Shapiro-Wilk normality test (residuals):")
print(shapiro_result)

## 8. Homogeneity of variance
levene_result <- leveneTest(Total_Sales ~ Region, data = region_monthly_sampled)
print("Levene test for homogeneity of variance:")
print(levene_result)

## 9. One-way ANOVA
anova_model <- aov(Total_Sales ~ Region, data = region_monthly_sampled)
anova_summary <- summary(anova_model)
print("One-way ANOVA result:")
print(anova_summary)

## 10. Tukey HSD test
tukey_result <- TukeyHSD(anova_model)
print("Tukey HSD post-hoc comparison:")
print(tukey_result)





##
# ======================================
# 0. 读取 CSV 数据
# ======================================
sales_data <- read.csv("C:/Users/HP/Desktop/tesla_deliveries_dataset_2015_2025.csv",
                       stringsAsFactors = TRUE)

# 清理列名（防止有空格）
colnames(sales_data) <- trimws(colnames(sales_data))

# 确保列类型正确
sales_data$Region <- as.factor(sales_data$Region)
sales_data$Model  <- as.factor(sales_data$Model)

# 清理 Estimated_Deliveries 列（防止有非数字符号）
sales_data$Estimated_Deliveries <- as.numeric(
  gsub("[^0-9.-]", "", sales_data$Estimated_Deliveries)
)

# ======================================
# 1. 过滤出 2024 年 North America 五个车型的数据
# ======================================
library(dplyr)

North_America_data <- sales_data %>%
  filter(Region == "North America", Year == 2024)

# 检查车型数量
table(North_America_data$Model)

# ======================================
# 2. 每个车型随机抽取 9 个月的数据
# ======================================
set.seed(123)

North_America_sample <- North_America_data %>%
  group_by(Model) %>%
  sample_n(9) %>%
  ungroup()

head(North_America_sample)

# ======================================
# 3. 正态性检验（Shapiro-Wilk）
# ======================================
shapiro_results_NA <- North_America_sample %>%
  group_by(Model) %>%
  summarise(p_value = shapiro.test(Estimated_Deliveries)$p.value)

print(shapiro_results_NA)

# ======================================
# 4. 方差齐性检验（Levene Test）
# ======================================
library(car)

leveneTest(Estimated_Deliveries ~ Model, data = North_America_sample)

# ======================================
# 5. One-way ANOVA
# ======================================
anova_NA <- aov(Estimated_Deliveries ~ Model, data = North_America_sample)
summary(anova_NA)

# ======================================
# 6. 事后检验（Tukey HSD）
# ======================================
TukeyHSD(anova_NA)


# ======================================
# 0. 读取 CSV 数据
# ======================================
sales_data <- read.csv("C:/Users/HP/Desktop/tesla_deliveries_dataset_2015_2025.csv",
                       stringsAsFactors = TRUE)

# 清理列名（防止有空格）
colnames(sales_data) <- trimws(colnames(sales_data))

# 确保列类型正确
sales_data$Region <- as.factor(sales_data$Region)
sales_data$Model  <- as.factor(sales_data$Model)

# 清理 Estimated_Deliveries 列（如果有逗号或单位会导致非数字）
sales_data$Estimated_Deliveries <- as.numeric(
  gsub("[^0-9.-]", "", sales_data$Estimated_Deliveries)
)

# ======================================
# 1. 过滤出 2024 年 *欧洲 Europe* 五个车型的数据
# ======================================
library(dplyr)

Europe_data <- sales_data %>%
  filter(Region == "Europe", Year == 2024)

# 查看五个车型数量
table(Europe_data$Model)

# ======================================
# 2. 每个车型随机抽取 9 个月的数据
# ======================================
set.seed(123)  # 确保结果可复现

Europe_sample <- Europe_data %>%
  group_by(Model) %>%
  sample_n(9) %>%
  ungroup()

head(Europe_sample)

# ======================================
# 3. 正态性检验（Shapiro-Wilk）
# ======================================
shapiro_results_EU <- Europe_sample %>%
  group_by(Model) %>%
  summarise(p_value = shapiro.test(Estimated_Deliveries)$p.value)

print(shapiro_results_EU)

# ======================================
# 4. 方差齐性检验（Levene Test）
# ======================================
library(car)

leveneTest(Estimated_Deliveries ~ Model, data = Europe_sample)

# ======================================
# 5. One-way ANOVA
# ======================================
anova_EU <- aov(Estimated_Deliveries ~ Model, data = Europe_sample)
summary(anova_EU)

# ======================================
# 6. 事后检验 Tukey HSD（如果显著）
# ======================================
TukeyHSD(anova_EU)

# ======================================
# 0. 读取 CSV 数据
# ======================================
sales_data <- read.csv("C:/Users/HP/Desktop/tesla_deliveries_dataset_2015_2025.csv",
                       stringsAsFactors = TRUE)

# 清理列名（防止有空格）
colnames(sales_data) <- trimws(colnames(sales_data))

# 确保列类型正确
sales_data$Region <- as.factor(sales_data$Region)
sales_data$Model  <- as.factor(sales_data$Model)

# 清理 Estimated_Deliveries 列（防止逗号或文本影响转换）
sales_data$Estimated_Deliveries <- as.numeric(
  gsub("[^0-9.-]", "", sales_data$Estimated_Deliveries)
)

# ======================================
# 1. 过滤 Middle East 2024 五个车型的数据
# ======================================
library(dplyr)

Middle_East_data <- sales_data %>%
  filter(Region == "Middle East", Year == 2024)

# 查看车型数量，每车型应为 12 个月
table(Middle_East_data$Model)

# ======================================
# 2. 每个车型随机抽取 9 个月的数据
# ======================================
set.seed(123)

Middle_East_sample <- Middle_East_data %>%
  group_by(Model) %>%
  sample_n(9) %>%
  ungroup()

head(Middle_East_sample)

# ======================================
# 3. 正态性检验（Shapiro-Wilk）
# ======================================
shapiro_results_ME <- Middle_East_sample %>%
  group_by(Model) %>%
  summarise(p_value = shapiro.test(Estimated_Deliveries)$p.value)

print(shapiro_results_ME)

# ======================================
# 4. 方差齐性检验（Levene Test）
# ======================================
library(car)

leveneTest(Estimated_Deliveries ~ Model, data = Middle_East_sample)

# ======================================
# 5. One-way ANOVA
# ======================================
anova_ME <- aov(Estimated_Deliveries ~ Model, data = Middle_East_sample)
summary(anova_ME)

# ======================================
# 6. 事后检验（Tukey HSD）
# ======================================
TukeyHSD(anova_ME)

            

