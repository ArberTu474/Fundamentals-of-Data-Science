# Data Preparation, Excel and SQL

## 1. Dataset Preparation

For this project, I used the [Wine Quality Dataset](https://archive.ics.uci.edu/dataset/186) from the UCI Machine Learning Repository.

The aim is to study how the chemical properties of wine are related to its quality score.

### 1.1 Dataset Selection

I used both the red and white wine datasets. This gave us more data and allowed us to compare the two wine types.

| Dataset | Number of records |
| --- | ---: |
| Red wine | 1599 |
| White wine | 4898 |
| Total | 6497 |

### 1.2 Dataset Integration

I combined the red and white wine datasets into one dataset.

I replaced spaces in the column names with underscores. I also added a column called `wine_type` to show whether each wine was red or white.

The combined dataset contained 6497 records and 13 columns.

### 1.3 Data Quality Checks

I checked the dataset for:

- Missing values
- Duplicate records
- Incorrect data types
- Invalid values
- Outliers, which are unusually high or low measurements

#### 1.3.1 Missing Values

I used the Excel `COUNTBLANK` function to check for empty cells in the dataset.

The result was `0`, meaning that no values were missing.

#### 1.3.2 Duplicate Records

I created a temporary column called `row_signature`. I used the `TEXTJOIN` function to combine all 13 values in each row into one text value.

I then used conditional formatting to highlight repeated row signatures. A total of 2169 records belonged to groups of identical records. This number included the first record in each duplicate group, as well as its extra copies.

I removed 1177 extra copies and kept one copy of each unique record. This left 5320 records.

Removing exact duplicates reduces the risk of the same record appearing in both the training and test data during machine learning. This problem is called data leakage.

However, the dataset does not have a unique identifier for each wine sample. Some identical records could therefore be different samples with the same measurements. I kept the original dataset in the `raw_data` worksheet.

#### 1.3.3 Incorrect Data Types

In the `data_audit` worksheet, I listed all numerical columns. I used `ROWS` and `COUNT` to check whether any values in these columns were not numbers.

All checks returned `0`. No non-numeric values were found in the numerical columns.

#### 1.3.4 Invalid Values

In the `data_audit` worksheet, I used `COUNTIF` and `SUMPRODUCT` to check for invalid values.

The checks covered:

- Negative chemical measurements
- Values outside the allowed ranges
- Quality scores outside 0–10 or scores that were not whole numbers
- Wine types other than `red` or `white`
- Free sulfur dioxide values greater than total sulfur dioxide

None of these checks found invalid values, so no corrections were needed.

#### 1.3.5 Outliers

I created an `outlier_analysis` worksheet. I used the Interquartile Range (IQR) method to find possible outliers in all 11 chemical variables.

The IQR is the difference between the first quartile (Q1) and the third quartile (Q3). Values below Q1 − 1.5 × IQR or above Q3 + 1.5 × IQR were counted as possible outliers.

I checked red and white wines separately because their chemical measurements have different distributions.

After removing duplicate records:

- Red wine had a higher outlier percentage in 9 of the 11 chemical variables.
- Residual sugar had the highest outlier percentage in red wine, at 9.27%.
- Citric acid had the highest outlier percentage in white wine, at 5.35%.
- White wine had no alcohol outliers.

I used conditional formatting to highlight the outlier counts and percentages. This made the results easier to compare.

I kept the outliers because unusual measurements are not necessarily errors. Removing them without clear evidence could remove useful information.

### 1.4 Final Dataset and Cleaning Summary

I recorded the cleaning decisions and final dataset size in the `data_audit` worksheet.

No missing values, incorrect data types or values that failed the validation rules were found. I kept the possible outliers and removed 1177 exact duplicate copies.

| Dataset stage | Number of records |
| --- | ---: |
| Original dataset | 6497 |
| Duplicate copies removed | 1177 |
| Final dataset | 5320 |
| Red wines in the final dataset | 1359 |
| White wines in the final dataset | 3961 |

The combined dataset originally had 13 columns. Adding the calculated `quality_band` column, explained in Section 2.2.2, increased the final dataset to 14 columns.

I exported the prepared data from the `working_data` worksheet as `Dataset/combined_wine_dataset.csv`. All team members will use this dataset for further analysis, statistical tests and machine learning. The original data remains in the `raw_data` worksheet.

---

## 2. Excel Analysis

### 2.1 Descriptive Statistics

#### 2.1.1 Overall Descriptive Statistics

I created a `descriptive_statistics` worksheet to summarize all numerical variables in the cleaned dataset.

For each variable, I calculated:

- Count: the number of values
- Mean: the average value
- Median: the middle value when the values are sorted
- Minimum: the lowest value
- Maximum: the highest value
- Standard deviation: a measure of how spread out the values are
- First and third quartiles (Q1 and Q3): the values marking the lower 25% and 75% of the data

These statistics describe the typical measurements and their spread across the 5320 wine samples.

#### 2.1.2 Descriptive Statistics by Wine Type

I added a second table in the `descriptive_statistics` worksheet to summarize red and white wines separately.

I used the `FILTER` function to select each wine type before calculating the statistics. This made it easier to compare their chemical properties and quality scores.

#### 2.1.3 Interpretation of Results

The average quality score for all wines was 5.80, and the median was 6.

White wine had a slightly higher average quality score of 5.85, compared with 5.62 for red wine.

Red wine had higher average fixed acidity, volatile acidity and sulphate levels. White wine had higher average residual sugar and sulfur dioxide levels.

Both wine types had similar average alcohol content.

These results show the main differences between red and white wines before looking at how chemical properties relate to quality.

### 2.2 Quality Analysis

#### 2.2.1 Quality Score Distribution

In the `quality_analysis` worksheet, I used `COUNTIF` to count the wines with each quality score. I divided each count by the total number of wines to calculate its percentage.

I created a column chart to show how common each quality score was.

#### 2.2.2 Quality Band Classification

I added a calculated column called `quality_band` to group the quality scores into three categories:

| Quality band | Quality scores |
| --- | --- |
| Low | 0–4 |
| Medium | 5–6 |
| High | 7–10 |

I defined these categories for this project to make comparisons easier.

I calculated the number and percentage of wines in each band. I also created a doughnut chart to show their shares of the dataset.

#### 2.2.3 Quality Comparison by Wine Type

I used `COUNTIFS` to count the red and white wines in each quality band.

I calculated percentages separately for each wine type. This was important because the dataset had more white wines than red wines.

I created a clustered column chart to show the percentages for red and white wines side by side.

### 2.3 PivotTable Analysis

#### 2.3.1 Chemical Properties by Wine Type

I created a PivotTable in the `pivot_tables` worksheet to compare the average values of all 11 chemical variables for red and white wines.

Red wine had higher average fixed acidity, volatile acidity, chloride and sulphate levels. White wine had higher average residual sugar and sulfur dioxide levels.

Both wine types had similar average alcohol content.

#### 2.3.2 Chemical Properties by Quality Score

I created a second PivotTable in the `pivot_tables` worksheet to compare average chemical measurements for each quality score.

I included the number of samples for each score. I also added a wine-type filter so that red and white wines could be examined separately.

Quality scores of 5 and 6 were the most common. Together, they made up 76.60% of the dataset.

Higher-rated wines generally had:

- Higher alcohol content
- Lower volatile acidity
- Lower chloride levels
- Lower density

These patterns suggest that these measurements may help predict wine quality.

However, the lowest and highest quality scores had few samples. Their averages may be less reliable. These patterns also do not prove that changing a chemical measurement causes a change in wine quality.

#### 2.3.3 Chemical Properties by Quality Band

I created a third PivotTable in the `pivot_tables` worksheet to compare average chemical measurements across the Low, Medium and High quality bands.

The quality bands had the following shares:

| Quality band | Percentage of wines |
| --- | ---: |
| Low | 4.44% |
| Medium | 76.60% |
| High | 18.97% |

The percentages add up to 100.01% because they are rounded to two decimal places.

The High quality band had the highest average alcohol content, at 11.57%.

From the Low band to the High band, average volatile acidity and chloride levels decreased. Average citric acid and sulphate levels increased.

Using broader quality bands makes comparisons easier. It also combines scores with few samples into larger groups. The results suggest that several chemical properties may help predict wine quality.

### 2.4 Data Visualization

#### 2.4.1 Quality Distribution Charts

I created three charts in the `quality_analysis` worksheet:

- A column chart showing the number of wines with each quality score
- A doughnut chart showing the share of wines in each quality band
- A clustered column chart comparing quality-band percentages for red and white wines

The charts show that most wines were in the Medium quality band. They also show that white wine had a higher percentage of wines in the High quality band than red wine.

#### 2.4.2 Chemical Measurement Distributions

I created three histograms in the `charts` worksheet. These show how alcohol content, volatile acidity and residual sugar were distributed.

Most wines had an alcohol content between 9% and 12%.

Volatile acidity and residual sugar had right-skewed distributions. This means that most values were relatively low, while a smaller number were much higher.

The histograms made it easier to see common values and how widely the measurements varied.

#### 2.4.3 Relationships Between Chemical Properties and Quality

I created three line charts in the `charts` worksheet to compare quality scores with:

- Average alcohol content
- Average volatile acidity
- Average chloride levels

I used `AVERAGEIF` to calculate the average measurement for each quality score.

Higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels. These were general patterns, rather than changes that happened at every step between scores.

The results suggest that these measurements may help predict wine quality.

However, quality scores of 3 and 9 had very few samples, so their averages should be treated carefully. The charts show relationships, but they do not prove cause and effect.

### 2.5 Key Findings and Conclusion

The main findings from the Excel analysis were:

- Most wines were in the Medium quality band, which contained 76.60% of the dataset.
- White wine had a slightly higher average quality score of 5.85, compared with 5.62 for red wine.
- Red wine had higher average fixed acidity, volatile acidity, chloride and sulphate levels.
- White wine had higher average residual sugar and sulfur dioxide levels.
- Higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels.
- Residual sugar and volatile acidity had right-skewed distributions, with fewer very high values.

The analysis identified patterns that may be useful for predicting wine quality. However, some quality scores were much more common than others. Quality ratings also depend on human judgement. Both points should be considered when interpreting the results.

These findings provide a starting point for further statistical analysis and machine learning.

---

## 3. SQL Analysis

### 3.1 Database Preparation

#### 3.1.1 Database Schema and Table Creation

I chose SQLite because it is lightweight and does not need a separate database server.

I used the SQLTools extension in Visual Studio Code to manage the database and run SQL queries.

I created a database called `wine_quality.db` and a table called `wines`. The table contained the 14 columns from the prepared dataset.

I set suitable data types and constraints, which are rules for the values allowed in the table. These rules help keep the data consistent.

#### 3.1.2 Dataset Import and Verification

I exported the `working_data` worksheet as `Dataset/combined_wine_dataset.csv` and imported it into SQLite.

I then used SQL queries to check the total number of records and the number of records for each wine type.

The database contained 5320 records:

- 1359 red wines
- 3961 white wines

These counts matched the cleaned Excel dataset.

### 3.2 SQL Queries

#### 3.2.1 Data Filtering and Sorting

I used `SELECT`, `WHERE`, `AND`, `ORDER BY` and `LIMIT` to select, filter and sort records.

The queries were used to:

- Select red wines
- Find wines with a quality score of at least 7 and alcohol content of at least 11%
- Display the 10 highest-rated wines, using alcohol content to sort wines with the same quality score
- Examine wines in the Low quality band

These queries helped explore specific groups of wines based on their quality scores and chemical measurements.

#### 3.2.2 Wine Quality Distribution

I used `COUNT` with `GROUP BY` to calculate the number of wines for each quality score and quality band. I also calculated their percentages of the full dataset.

Quality score 6 was the most common, at 43.67%. Score 5 was next, at 32.93%.

Together, scores 5 and 6 formed the Medium quality band and made up 76.60% of the dataset.

The Low quality band contained 4.44% of the wines, while the High quality band contained 18.97%.

These results matched the Excel analysis.

#### 3.2.3 Chemical Properties by Wine Type

I used `AVG` with `GROUP BY` to calculate average chemical measurements and quality scores separately for red and white wines.

Red wine had higher average fixed acidity, volatile acidity, chloride and sulphate levels.

White wine had higher average residual sugar and sulfur dioxide levels. Both wine types had similar average alcohol content.

White wine had a slightly higher average quality score of 5.85, compared with 5.62 for red wine.

These results matched the Excel analysis.

#### 3.2.4 Chemical Properties by Quality Score

I used `AVG`, `COUNT` and `GROUP BY` to compare average chemical measurements and sample counts for each quality score.

Average alcohol content increased from 9.87% at quality score 5 to 12.18% at quality score 9.

Higher-rated wines also generally had lower volatile acidity, chloride levels and density.

Quality scores of 3 and 9 had few samples, so their averages should be treated carefully.

These results matched the Excel findings and suggest that several chemical measurements may help predict wine quality.

### 3.3 Relational Analysis

#### 3.3.1 Quality Band Lookup Table

I created a second table called `quality_bands`.

This table stored:

- The quality-band name
- The minimum quality score for the band
- The maximum quality score for the band
- A description of the band

I set `quality_band` as the primary key. This means that each band name can appear only once in the lookup table.

The table allows wine records to be linked to their quality-band definitions using SQL joins.

#### 3.3.2 Chemical Properties by Quality Band Using JOIN

I used an `INNER JOIN` to connect the `wines` and `quality_bands` tables. Each wine was matched to a band based on whether its quality score fell within that band's score range.

I then used `AVG` and `GROUP BY` to calculate average chemical measurements for each band.

| Quality band | Average alcohol content |
| --- | ---: |
| Low | 10.22% |
| Medium | 10.32% |
| High | 11.57% |

The High quality band had the highest average alcohol content.

From the Low band to the High band, average volatile acidity and chloride levels decreased. Average citric acid and sulphate levels increased.

The results matched the Excel analysis. This also showed how related database tables can be joined to compare groups of wines.

### 3.4 Key Findings and Conclusion

The SQL analysis produced the same reported results as the Excel analysis. It demonstrated filtering, sorting, summary calculations, grouping and joins between tables.

The main findings were:

- Most wines were in the Medium quality band, which contained 76.60% of the dataset.
- White wine had a slightly higher average quality score than red wine.
- Red and white wines differed in several chemical properties.
- Higher-quality wines generally had higher alcohol content and lower volatile acidity and chloride levels.
- Joining the wine records with the quality-band lookup table made it easier to compare quality categories.

The agreement between the Excel and SQL results supports the consistency of the calculations across both tools.
