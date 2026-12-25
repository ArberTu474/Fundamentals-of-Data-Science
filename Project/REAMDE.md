# Topic 14 – Product Quality Score Prediction from Chemical Measurements

## Project description

The goal of this project is to analyze how the chemical properties of red and white wines, such as alcohol content, acidity and sugar, are related to their quality ratings. We will use Excel, SQL, Python, statistics and machine learning to analyze the data and predict wine quality.

**Dataset:** [UCI Wine Quality](https://archive.ics.uci.edu/dataset/186)

## Group responsibilities

- Combine the red and white wine datasets.
- Agree on a common data-cleaning approach.
- Use the same prepared dataset throughout the project.
- Combine and review the results from each member.
- Prepare the final report (8–12 pages).
- Prepare the final presentation (10–15 slides).

### 1. Dataset preparation

- Download and understand the dataset.
- Identify the input variables and the target variable (quality).
- Check for missing values, duplicates and outliers.
- Document any cleaning decisions.

### 2. Excel analysis

- Calculate descriptive statistics (mean, median, minimum, maximum, standard deviation).
- Analyze the distribution of wine quality scores.
- Create PivotTables comparing chemical properties across quality levels.
- Create at least two meaningful charts.

### 3. SQL analysis

- Import the dataset into a database.
- Create quality bands (Low, Medium, High).
- Write queries using filtering, grouping and aggregation.
- Create a quality-band lookup table and perform a JOIN.

### 4. Python exploratory data analysis (EDA)

- Load and clean the dataset using Pandas.
- Create histograms, box plots and scatter plots.
- Create a correlation heatmap.
- Identify which chemical properties are most strongly associated with wine quality.

### 5. Statistical analysis

- Define a hypothesis, for example: Alcohol content is positively associated with wine quality.
- Perform an appropriate statistical test, such as Spearman correlation.
- Interpret the results and statistical significance.

### 6. Machine learning

- Split the dataset into training and testing sets.
- Train three models:
  - Mean or median prediction (baseline).
  - Linear Regression.
  - Random Forest Regressor.
- Evaluate and compare the models using MAE, RMSE and R².
- Explain which model performs best and why.

### 7. Conclusion

- Summarize the main findings.
- Identify the most important chemical properties.
- Discuss model limitations and the subjectivity of wine quality ratings.
- Avoid interpreting correlations as causal relationships.

### 8. Documentation and presentation

- Prepare the final written report.
- Prepare the presentation.
- Ensure all code and analysis are reproducible.

### Recommended tools

| Task             | Tools                  |
| ---------------- | ---------------------- |
| Excel            | Excel for the web      |
| SQL              | PostgreSQL with Docker |
| Python           | Jupyter Notebook       |
| Data analysis    | Pandas, NumPy          |
| Visualization    | Matplotlib, Seaborn    |
| Statistics       | SciPy                  |
| Machine learning | Scikit-learn           |
| Collaboration    | GitHub                 |

## Work distribution

### Member 1 – Data Preparation, Excel and SQL

- Inspect, combine and clean the datasets.
- Calculate descriptive statistics in Excel.
- Create PivotTables and charts.
- Import the dataset into a SQL database.
- Create SQL queries using filtering, aggregation and joins.

**Deliverables:** Cleaned dataset, Excel workbook and SQL script.

### Member 2 – Python Data Analysis and Statistics

- Perform exploratory data analysis (EDA).
- Create histograms, box plots and correlation heatmaps.
- Analyze relationships between chemical properties and wine quality.
- Compare red and white wines.
- Define and perform statistical hypothesis testing.
- Interpret the statistical results.

**Deliverable:** Python notebook containing data analysis and statistical testing.

### Member 3 – Machine Learning and Evaluation

- Prepare the data for machine learning.
- Split the dataset into training and testing sets.
- Implement a baseline prediction model.
- Train Linear Regression and Random Forest models.
- Evaluate and compare models using MAE, RMSE and R².
- Interpret model performance and limitations.

**Deliverable:** Python notebook containing machine learning models and evaluation.

Each member is responsible for documenting their own work for the final report and presentation.
