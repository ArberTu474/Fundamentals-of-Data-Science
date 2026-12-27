# Codex handoff — Fundamentals of Data Science, Topic 14

## What to do next

Continue helping Arber with Member 3's work (Machine Learning and Evaluation) in the local VS Code project. Member 1's work is complete. Do not redo it or create a separate Markdown report for Member 3: the Jupyter notebook must contain both executable code and concise explanatory Markdown cells, including interpretations and the conclusion.

First inspect the local project files and locate the prepared dataset. Work interactively, one subsection at a time, and explain what each step does in simple language. The user prefers short, practical instructions and wants to understand and verify the results before moving on. Do not invent results, assume a notebook has run, or overwrite existing files unnecessarily.

## Academic brief

Course: Fundamentals of Data Science
Topic 14: Product Quality Score Prediction from Chemical Measurements
Research question: How strongly do physicochemical measurements predict wine quality ratings?
Dataset: UCI Wine Quality, red and white Portuguese Vinho Verde wines.
Source: https://archive.ics.uci.edu/dataset/186
Citation: Cortez, P., Cerdeira, A., Almeida, F., Matos, T., & Reis, J. (2009). Wine Quality [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C56S3T. CC BY 4.0.

Professor's requirements: data audit; Excel summaries and charts; SQL filtering, grouping, aggregation and a meaningful join; Python exploratory data analysis, an explicit statistical hypothesis and appropriate test; a mean/median baseline, linear regression, a random forest regressor, and honest evaluation. Interpret limitations and avoid causal claims. Quality ratings are ordered and somewhat subjective.

## Team responsibilities

- Member 1 (completed): inspect, integrate and clean data; Excel descriptive statistics, PivotTables and charts; SQLite database and SQL queries; workbook, clean CSV, and SQL scripts.
- Member 2: Python EDA, histograms, box plots, correlation heatmaps, comparison of wine types, hypothesis testing and statistical interpretation. Their work is separate; do not duplicate their entire EDA in Member 3.
- Member 3 (current): prepare ML data, split train/test, baseline, linear regression and random forest, compare MAE/RMSE/R², interpret results and limitations. Deliver one reproducible Jupyter notebook, with Markdown explanations in the notebook rather than a separate report.

## Completed data preparation

- Original source files: winequality-red.csv (1,599 rows) and winequality-white.csv (4,898 rows).
- Combined: 6,497 rows, 13 columns after adding wine_type.
- Exact duplicate detection identified 2,169 records in duplicate groups (including first occurrences). Removed 1,177 additional duplicate records, retaining one of each unique row. This was verified by comparing the final clean data against the exact deduplication of the original.
- Cleaned data: 5,320 unique rows, 1,359 red and 3,961 white; no missing values, remaining exact duplicates or invalid numeric values. Potential outliers were retained rather than deleted because they may be valid measurements. Duplicate removal reduces identical-row overlap but may also remove genuinely distinct samples with identical recorded measurements; note this as a limitation.
- Original data and duplicate evidence were preserved in the Excel workbook.
- A calculated quality_band column was added later; the final working dataset has 14 columns.
- Expected cleaned file: winequality_cleaned.csv (locate the actual CSV in the project first).
- Final verified Excel workbook was named combined_wine_dataset (1).xlsx in the chat; its local filename might differ. Worksheet names follow snake_case: raw_data, working_data_duplicates, working_data, data_audit, outlier_analysis, descriptive_statistics, quality_analysis, pivot_tables, charts. The primary cleaned table is WineTable.
- SQL files in the user's project are expected to be schema.sql, wine_analysis.sql and wine_quality.db (SQLite). The wines table stores the 14 columns; quality_bands stores Low/Medium/High, their score ranges and descriptions. All final SQL summaries matched the cleaned Excel data.

### Cleaned dataset column names

fixed_acidity, volatile_acidity, citric_acid, residual_sugar, chlorides, free_sulfur_dioxide, total_sulfur_dioxide, density, ph, sulphates, alcohol, quality, wine_type, quality_band

Note the lowercase ph column (not pH). wine_type is red or white. quality is an integer sensory quality score. quality_band is Low (0–4), Medium (5–6), High (7–10).

Quality distribution (score: count):
3: 30; 4: 206; 5: 1,752; 6: 2,323; 7: 856; 8: 148; 9: 5.
Band counts: Low 236 (4.44%), Medium 4,075 (76.60%), High 1,009 (18.97%).

### Verified Excel/SQL findings useful for ML context

- Overall mean quality 5.7957, median 6, sample SD 0.8798.
- Mean red quality 5.6233; white 5.8548; both medians 6.
- Red wines have higher average fixed/volatile acidity, chlorides and sulphates. White wines have higher average residual sugar and sulfur dioxide. Mean alcohol: red 10.4323%, white 10.5894%.
- Higher quality generally associates with higher alcohol and lower volatile acidity/chlorides/density. Average alcohol increases from 9.8722% at score 5 to 12.18% at score 9; be careful because score 9 has only five samples, and score 3 has only 30.
- Mean alcohol by quality band: Low 10.2150%, Medium 10.3151%, High 11.5732%.
- Residual sugar and volatile acidity have right-skewed distributions. Red/white chemical distributions differ.
- IQR outliers are potential unusual values, not necessarily errors. Red residual sugar 9.27% flagged, white citric acid 5.35% flagged; retained.
- These are observational associations, not causation or proof of predictive value.

## Machine learning plan

Suggested numbering for the combined project: Section 5, reserving Section 4 for Member 2. Adapt to the team's final numbering if necessary.

### 5.1 Data Preparation
- 5.1.1 Dataset Loading and Inspection
- 5.1.2 Feature Selection and Encoding
- 5.1.3 Training and Testing Split

### 5.2 Model Training
- 5.2.1 Baseline Model
- 5.2.2 Linear Regression
- 5.2.3 Random Forest Regressor

### 5.3 Model Evaluation
- 5.3.1 Evaluation Metrics
- 5.3.2 Model Performance Comparison
- 5.3.3 Performance by Wine Type

### 5.4 Model Interpretation
- 5.4.1 Feature Importance
- 5.4.2 Model Limitations

### 5.5 Key Findings and Conclusion

## Implementation decisions and safeguards

- Task is regression: predict numerical quality, not quality_band. Use 11 numeric chemical measurements plus wine_type as inputs (12 input features before encoding).
- Exclude quality_band entirely from model inputs: it is derived directly from the target and would cause data leakage. Do not include quality itself as a predictor, row indices, or temporary analysis columns.
- Use a reproducible 80/20 split (random_state=42), expected 4,256 training and 1,064 test rows. Consider stratifying by discrete quality scores to preserve their imbalanced distribution; explicitly explain why if used. Do not split by unobserved or fabricated IDs.
- Encode wine_type as a categorical feature (e.g. OneHotEncoder with appropriate handling of unknown categories). Prefer a scikit-learn ColumnTransformer and Pipeline fit on training data only. One-hot encoding with one category dropped is reasonable for linear regression. Ensure each model uses the same split and features.
- Baseline: DummyRegressor(strategy="mean") predicting the training-set mean. Compare against LinearRegression() and RandomForestRegressor with fixed random_state and a simple documented configuration (e.g. n_estimators=200). Keep implementation beginner-friendly; if tuning, use cross-validation on training data only, never tune on the test set.
- Report MAE, RMSE and R² on the same held-out test set using continuous predicted scores; do not round predictions to integers before computing metrics. Lower MAE/RMSE and higher R² indicate better performance. Use root_mean_squared_error or sqrt(mean_squared_error) as appropriate for the installed scikit-learn version.
- Evaluate each model overall and on red/white test subsets, report counts alongside metrics, and discuss that small or imbalanced groups may produce noisy results.
- Recommended visuals: compact model comparison table/chart; actual vs predicted or residual plot for the best model; random forest feature importance. Do not treat importance as causation. Avoid choosing features based on test outcomes.
- Acknowledge subjective ratings, unequal score distribution, potential effect of deduplication and dataset-specific limitations. No medical or consumption recommendations; the analysis is statistical.
- Keep the notebook reproducible: run all cells from a fresh kernel and confirm there are no errors, outputs reflect code, and metrics are calculated rather than hard-coded.

## Local workflow

User runs Arch Linux, uses VS Code, prefers minimal global installs and has used mise for tool-version management. Inspect the actual local setup first. Use an existing Python environment or a project-local .venv, with pandas, numpy, scikit-learn, matplotlib, seaborn and ipykernel/Jupyter as needed. Do not install global packages unnecessarily. Use a dependency file or the existing project's package-management convention.

Recommended deliverable: wine_quality_ml.ipynb, with clear Markdown and code cells, tables, visualizations, findings and limitations. Keep the existing CSV and Member 1 files unchanged. Use a requirements.txt or existing dependency configuration to document reproducibility.

Start with 5.1.1 only: inspect the project, verify the dataset, choose/create the notebook and load the data. Show the code, actual results and next step. Let the user review before continuing to 5.1.2.
