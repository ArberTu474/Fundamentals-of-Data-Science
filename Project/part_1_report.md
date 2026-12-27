# Data Preparation, Excel and SQL

## 1. Dataset Preparation

For this project, we are using the
[Wine Quality Dataset](https://archive.ics.uci.edu/dataset/186)
provided by the UCI Machine Learning Repository.

The objective is to investigate the relationship between the chemical properties of wine and its quality rating.

### 1.1 Dataset Selection

I decided to use both the red and white wine datasets to increase the amount of available data and allow comparisons between the two wine types.

| Dataset    | Number of records |
| ---------- | ----------------: |
| Red Wine   |             1,599 |
| White Wine |             4,898 |
| Total      |             6,497 |

### 1.2 Dataset Integration

We create a combined dataset for the white and red whine.

During this process, I replaced spaces in the column names with underscores and introduced a new column called `wine_type` to distinguish red from white wine.

The combined dataset contains `6497` records and `13` columns.

### 1.3 Data Quality Assessment

The combined dataset was inspected for the following data quality issues:

- Missing values
- Duplicate records
- Incorrect data types
- Invalid values
- Outliers

#### 1.3.1 Missing Values

To check for missing values, I used the `COUNTBLANK` function in Excel across the entire dataset.

The function returned `0`, indicating that there were no missing values.

#### 1.3.2 Duplicate records

To identify duplicate records, I created a temporary column called `row_signature` using the `TEXTJOIN` function to combine all 13 column values for each row.

I then applied `Conditional Formatting` to highlight duplicate row signatures. A total of 2,169 records were highlighted as belonging to groups of identical records.

Since the dataset does not contain unique sample identifiers, identical records may represent different wine samples with the same recorded measurements.

> I decided to remove exact duplicate records while preserving one occurrence of each unique record. This reduces the risk of data leakage during machine learning. However, since the dataset does not contain unique sample identifiers, it is possible that some identical records represent independent wine samples. The original dataset was preserved in the `raw_data` worksheet.

#### 1.3.3 Incorrect Data Types

In the `data_audit` worksheet, I listed all numerical column names and used the `ROWS` and `COUNT` functions to identify any non-numeric values in each column.

All formulas returned `0`, indicating that no incorrect data types were found in the numerical columns.

#### 1.3.4 Invalid Values

In the `data_audit` worksheet, I used the `COUNTIF` and `SUMPRODUCT` functions to check for invalid values in each column.

I checked for negative chemical measurements, values outside expected ranges, invalid quality scores and incorrect wine types. I also verified that free sulfur dioxide did not exceed total sulfur dioxide.

No invalid values were identified, so no corrections were necessary.

#### 1.3.5 Outliers

I created a worksheet named `outlier_analysis` and used the Interquartile Range (IQR) method to identify potential outliers in each chemical variable. Red and white wines were analyzed separately because their chemical measurements have different distributions.

After removing duplicate records, red wine had a higher outlier percentage in 9 of the 11 chemical variables. Residual sugar had the highest outlier percentage in red wine at 9.27%, while citric acid had the highest percentage in white wine at 5.35%. No alcohol outliers were identified in white wine.

I used conditional formatting to highlight outlier counts and percentages, making the results easier to understand and compare.

I decided to retain the identified outliers because they may represent valid chemical measurements rather than incorrect data. Removing them without sufficient evidence could result in the loss of useful information.

### 1.4 Final Dataset and Cleaning Summary

After completing the data quality assessment, I summarized the cleaning decisions and verified the final number of records and variables in the `data_audit` worksheet.

No missing values, incorrect data types or invalid values were identified. Potential outliers were retained because they may represent valid chemical measurements.

Removing 1177 exact duplicate copies reduced the dataset from 6497 to 5320 records, comprising 1359 red wines and 3961 white wines. The integrated dataset contained 13 columns. Adding the derived quality_band column increased the final exported dataset to 14 columns.

---

## 2. Excel Analysis

### 2.1 Descriptive Statistics

#### 2.1.1 Overall Descriptive Statistics

I created a worksheet named `descriptive_statistics` to summarize all numerical variables in the cleaned dataset.

For each variable, I calculated the count, mean, median, minimum, maximum, standard deviation, and first and third quartiles.

These statistics provide an overview of the chemical measurements, their typical values, and how much they vary across the 5320 wine samples.

#### 2.1.2 Descriptive Statistics by Wine Type

In the `descriptive_statistics` worksheet, I created a second table to calculate descriptive statistics separately for red and white wines.

I used the `FILTER` function to separate the records by wine type before calculating the statistics. This allows for a more meaningful comparison between the chemical properties and quality ratings of the two wine types.

#### 2.1.3 Interpretation of Results

The overall average wine quality score was 5.80, with a median of 6. White wine had a slightly higher average quality score of 5.85 compared to 5.62 for red wine.

The descriptive statistics also revealed differences in chemical properties. Red wine had higher average fixed acidity, volatile acidity and sulphates, while white wine had higher average residual sugar and sulfur dioxide levels.

Both wine types had similar average alcohol content. These findings help us understand the differences between red and white wines before investigating how chemical properties are related to quality ratings.

## 2.2 Quality Analysis

### 2.2.1 Quality Score Distribution

In the `quality_analysis` worksheet, I used the `COUNTIF` function to calculate the number and percentage of wine samples for each quality score.

I created a column chart to visualize the distribution of quality ratings and identify the most and least common scores in the dataset.

#### 2.2.2 Quality Band Classification

I created a new calculated column called `quality_band` to group wine quality scores into three categories:

- Low (0–4)
- Medium (5–6)
- High (7–10).

These categories were defined for this project to simplify comparisons between wines with different quality ratings.

I calculated the number and percentage of wines in each category and created a doughnut chart to visualize their distribution.

#### 2.2.3 Quality Comparison by Wine Type

I used the `COUNTIFS` function to calculate the number of red and white wines in each quality band.

I also calculated percentages separately for each wine type to ensure a fair comparison between the two groups, since they contain different numbers of records.

A clustered column chart was created to visualize the differences in quality distribution between red and white wines.

### 2.3 PivotTable Analysis

#### 2.3.1 Chemical Properties by Wine Type

I created a PivotTable in the `pivot_tables` worksheet to compare the average values of all 11 chemical variables between red and white wines.

The results confirmed that red wine has higher average acidity, chlorides and sulphates, while white wine has higher average residual sugar and sulfur dioxide levels. Both wine types have similar average alcohol content.

#### 2.3.2 Chemical Properties by Quality Score

I created a PivotTable in the `pivot_tables` worksheet to compare average chemical measurements across different wine quality scores. I also included the number of samples and a filter to analyze red and white wines separately.

Quality scores of 5 and 6 were the most common, representing 76.60% of the dataset.

The results showed that higher-rated wines generally had higher alcohol content and lower volatile acidity, chloride levels and density. These observations suggest that these chemical properties may be useful for predicting wine quality.

However, the lowest and highest quality scores contain relatively few samples, making their averages less representative. These relationships do not necessarily imply causation.

#### 2.3.3 Chemical Properties by Quality Band

I created a third PivotTable in the `pivot_tables` worksheet to compare average chemical measurements across the Low, Medium and High quality bands.

Most wines belong to the Medium quality band (76.60%), followed by High (18.97%) and Low (4.44%).

High-quality wines had the highest average alcohol content at 11.57%. The results also showed that average volatile acidity and chloride levels decreased as quality increased, while citric acid and sulphate levels increased.

Grouping quality scores into broader categories makes comparisons easier and reduces the influence of individual quality scores containing very few samples. These findings suggest that several chemical properties may be useful for predicting wine quality.

### 2.4 Data Visualization

#### 2.4.1 Quality Distribution Charts

I created three charts in the `quality_analysis` worksheet to visualize the distribution of quality scores, quality bands and differences between red and white wines.

These visualizations show that most wines have medium quality ratings and that white wine has a higher proportion of wines in the High quality band.

#### 2.4.2 Chemical Measurement Distributions

I created three histograms in the `charts` worksheet to visualize the distributions of alcohol content, volatile acidity and residual sugar.

Most wines had an alcohol content between 9% and 12%. Volatile acidity and residual sugar showed right-skewed distributions, meaning that most wines had relatively low measurements while a smaller number had considerably higher values.

These visualizations provide a better understanding of how the chemical measurements are distributed across the dataset.

#### 2.4.3 Relationships Between Chemical Properties and Quality

I created three line charts in the `charts` worksheet to visualize the relationship between wine quality scores and average alcohol content, volatile acidity and chloride levels. I used the `AVERAGEIF` function to calculate the average measurements for each quality score.

The results showed that higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels. These patterns suggest that the selected chemical properties may be useful for predicting wine quality.

However, quality scores of 3 and 9 contain very few samples, so their averages should be interpreted carefully. These relationships also do not necessarily imply causation.uality

### 2.5 Key Findings and Conclusion

The Excel analysis revealed several important findings about the chemical properties and quality ratings of red and white wines:

- Most wines belonged to the Medium quality band, representing 76.60% of the dataset.
- White wine had a slightly higher average quality score (5.85) than red wine (5.62).
- Red wine generally had higher acidity, chloride and sulphate levels, while white wine had higher residual sugar and sulfur dioxide levels.
- Higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels.
- Residual sugar and volatile acidity showed right-skewed distributions, meaning that higher measurements were less common.

The Excel analysis helped identify important patterns and chemical properties that may be useful for predicting wine quality. However, the unequal distribution of quality scores and the subjective nature of quality ratings should be considered when interpreting the results.

These findings provide a foundation for further statistical analysis and machine learning.

## 3. SQL Analysis

### 3.1 Database Preparation

#### 3.1.1 Database Schema and Table Creation

I selected SQLite because it is lightweight and does not require a dedicated database server. I also used the SQLTools extension in Visual Studio Code to manage the database and execute SQL queries.

I created a database called `wine_quality.db` and defined a table named `wines` containing the 14 variables from the prepared dataset. Appropriate data types and constraints were defined to maintain data consistency.

#### 3.1.2 Dataset Import and Verification

I exported the `working_data` worksheet as a CSV file and imported it into the SQLite database.

After importing the dataset, I used SQL queries to verify the total number of records and the number of samples for each wine type. The database contained 5,320 records, consisting of 1,359 red wines and 3,961 white wines.

### 3.2 SQL Queries

#### 3.2.1 Data Filtering and Sorting

I used the `SELECT`, `WHERE`, `AND`, `ORDER BY` and `LIMIT` statements to retrieve, filter and sort records from the database.

The queries were used to retrieve red wines, identify high-quality wines with higher alcohol content, display the highest-rated wines and examine low-quality wines.

These queries allow us to explore specific groups of wine samples based on their quality ratings and chemical measurements.

#### 3.2.2 Wine Quality Distribution

I used the `COUNT` and `GROUP BY` functions to calculate the number and percentage of wines for each quality score and quality band.

The results confirmed the findings from the Excel analysis. Quality scores of 5 and 6 were the most common, while the Medium quality band contained 76.60% of all wine samples.

Quality score 6 was the most common, representing 43.67% of the dataset, followed by score 5 at 32.93%. Only 4.44% of wines belonged to the Low quality band, while 18.97% belonged to the High quality band.

The SQL results match the Excel analysis, confirming consistency between the two analytical methods.

#### 3.2.3 Chemical Properties by Wine Type

I used the `AVG` and `GROUP BY` functions to calculate the average chemical measurements and quality ratings separately for red and white wines.

The results showed that red wine had higher average fixed acidity, volatile acidity, chloride and sulphate levels, while white wine had higher average residual sugar and sulfur dioxide levels. Both wine types had similar average alcohol content.

White wine had a slightly higher average quality score of 5.85 compared to 5.62 for red wine.

The SQL results matched the previous Excel analysis, confirming consistency between the two analytical methods.

#### 3.2.4 Chemical Properties by Quality Score

I used the `AVG`, `COUNT` and `GROUP BY` functions to compare average chemical measurements across different quality scores.

The results showed that average alcohol content increased from 9.87% to 12.18% between quality scores 5 and 9. Higher-rated wines also generally had lower volatile acidity, chloride levels and density.

However, quality scores of 3 and 9 contained relatively few samples, so their average measurements should be interpreted carefully.

These findings were consistent with the Excel analysis and suggest that several chemical properties may be useful for predicting wine quality.

### 3.3 Relational Analysis

#### 3.3.1 Quality Band Lookup Table

I created a second table named `quality_bands` to store the quality categories, their minimum and maximum quality scores, and their descriptions.

The `quality_band` column was defined as the primary key to ensure that each category is unique.

This table allows wine records to be linked to their corresponding quality band definitions using SQL JOIN operations.

#### 3.3.2 Chemical Properties by Quality Band Using JOIN

I used an `INNER JOIN` to connect the `wines` and `quality_bands` tables based on the defined quality score ranges. I then used the `AVG` and `GROUP BY` functions to calculate average chemical measurements for each quality band.

The results showed that high-quality wines had the highest average alcohol content at 11.57%, compared to 10.32% for medium-quality wines and 10.22% for low-quality wines.

Average volatile acidity and chloride levels decreased as quality increased, while citric acid and sulphate levels increased.

The results matched the previous Excel analysis and demonstrated how relational database tables can be combined to produce meaningful analytical results.

### 3.4 Key Findings and Conclusion

The SQL analysis successfully reproduced the results obtained during the Excel analysis and demonstrated the use of filtering, sorting, aggregation, grouping and relational joins.

The main findings were:

- Most wines belonged to the Medium quality band, representing 76.60% of the dataset.
- White wine had a slightly higher average quality score than red wine.
- Red and white wines showed noticeable differences in their chemical properties.
- Higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels.
- Joining wine records with the quality band lookup table allowed for easier comparison between quality categories.

The consistency between the Excel and SQL results confirms that the dataset was prepared and analyzed correctly.
