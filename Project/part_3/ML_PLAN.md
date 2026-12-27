# Wine Quality Machine Learning Plan

## Goal and learning workflow

Research question: **How strongly do physicochemical measurements predict wine quality ratings?**

Machine learning learns patterns from examples. Here, each row is a wine sample,
the inputs (features) are its chemical measurements and wine type, and the target
is its numerical `quality` score. Predicting a number is called **regression**.

Work through one subsection at a time:
1. Explain the idea in simple language.
2. Give the practical steps and notebook cells to run.
3. Inspect the actual outputs together.
4. Explain the findings and let Arber review before continuing.

The deliverable is `notebooks/wine_quality_ml.ipynb`, containing executable code,
short explanations, tables, plots, interpretations, and the conclusion.
This file is a working roadmap; the notebook contains the academic write-up.

### Writing style

- Write in English in both the notebook and the chat.
- Keep beginner explanations, running instructions, and learning questions in
  the chat. Keep these explanations short and simple.
- Include only submission material in the notebook: the research question,
  methods, executable analysis, results, interpretations, and references.
- Use clear, professional English with short sentences and familiar words.
  Explain necessary technical terms briefly when they help the report.
- Keep the notebook structure simple and logical, starting with section 1.
- Describe completed work and actual results accurately. Update planned-method
  wording as each later subsection is completed.

## Project setup

- Prepared dataset: `datasets/processed/combined_wine_dataset.csv`, inside `part_3`.
  This is an unchanged copy of `Project/Dataset/combined_wine_dataset.csv` and
  contains all data needed for the machine learning notebook.
- Verified starting data: 5,320 rows, 14 columns, 1,359 red and 3,961 white wines;
  no empty fields or exact duplicate rows.
- Use the existing uv-managed `.venv`; record dependencies in `pyproject.toml`
  and `uv.lock`. Recreate it with `uv sync --locked` from `part_3`.
- Required libraries: pandas, numpy, scikit-learn, matplotlib, and seaborn.
- Use ipykernel for VS Code notebooks and nbclient for execution checks.
- Use relative paths so the notebook works in another checkout with the same
  project structure.
- Preserve the prepared data and existing team work.

## 1.1 Data Preparation

### 1.1.1 Dataset Loading and Inspection

The notebook starts with `1. Machine Learning and Evaluation` and uses the
same subsection numbering as this plan.

Simple idea: check that we have opened the right table before teaching a model.

Steps:
- Prepare the environment and select `.venv/bin/python` as the notebook kernel.
- Create the notebook introduction and include the dataset citation.
- Load the prepared CSV, display its first rows and dimensions.
- Inspect column types, missing values, duplicates, and wine-type counts.
- Confirm that the dataset matches the handoff.

Checkpoint: understand what the rows and columns represent. Pause here before
feature selection.

### 1.1.2 Feature Selection and Encoding

Simple idea: separate the information supplied to the model from the answer.

Steps:
- Create `X` from the 11 chemical measurements plus `wine_type`.
- Create `y` from `quality`.
- Exclude `quality_band`: it is calculated from the answer and would leak
  information into the model. Also exclude the target and any index columns.
- Encode red/white labels as numeric indicators with `OneHotEncoder`.
- Use a `ColumnTransformer` and `Pipeline` to apply preprocessing consistently.
  Fit preprocessing only after splitting, using training data.

Checkpoint: explain the inputs, target, encoding, and data leakage.

### 1.1.3 Training and Testing Split

Simple idea: test on examples that the model did not learn from.

Steps:
- Make an 80/20 split with `random_state=42`.
- Expect 4,256 training rows and 1,064 test rows.
- Stratify by quality score to approximately preserve the score distribution.
- Use the same split and features for every model.
- Keep the test set separate from training and model tuning.

Checkpoint: explain why training and testing need separate data.

## 1.2 Model Training

### 1.2.1 Baseline Model

Simple idea: predict the training-set mean for every wine.

- Fit `DummyRegressor(strategy="mean")`.
- Explain that this is the benchmark the other models should improve on.

### 1.2.2 Linear Regression

Simple idea: learn a weighted combination of the inputs.

- Fit `LinearRegression` with the preprocessing pipeline.
- Drop one wine-type category during encoding to avoid redundant indicators.
- Explain the model's basic assumptions without heavy mathematics.

### 1.2.3 Random Forest Regressor

Simple idea: average many decision trees, each asking questions about the inputs.

- Fit `RandomForestRegressor(n_estimators=200, random_state=42)`.
- Explain how trees can capture more complicated relationships.
- Begin with a simple fixed configuration. If tuning becomes necessary, use
  cross-validation on training data only.

Checkpoint: understand the basic approach of each model.

## 1.3 Model Evaluation

### 1.3.1 Evaluation Metrics

- **MAE:** average absolute error in quality-score points; lower is better.
- **RMSE:** error in quality-score points with extra weight on large errors;
  lower is better.
- **R²:** 1 is perfect, 0 matches predicting the test-set mean, and negative
  values are worse than that reference; higher is better. This reference differs
  slightly from our baseline, which uses the training-set mean.
- Evaluate continuous predictions without rounding them to integers.

### 1.3.2 Model Performance Comparison

- Calculate all metrics on the same held-out test set.
- Create a compact comparison table and chart.
- Compare the models with the baseline.
- Plot actual versus predicted quality for the strongest-performing model.
- Do not use test results to iteratively change features or tune models.

### 1.3.3 Performance by Wine Type

- Evaluate each model on red and white test subsets.
- Include sample counts with the metrics.
- Discuss uncertainty from smaller or imbalanced groups.

Checkpoint: explain whether the models improve on the baseline and by how much.

## 1.4 Model Interpretation

### 1.4.1 Feature Importance

- Plot random forest feature importance.
- Explain that importance describes model behavior, not causation.
- Note that correlated inputs can share or distort importance rankings.

### 1.4.2 Model Limitations

Discuss:
- Subjective, ordered quality ratings modeled as numerical scores.
- Most scores falling near the middle; very few extreme-quality examples.
- Unequal numbers of red and white wines.
- Possible removal of distinct samples with identical recorded values during
  deduplication.
- Limits of applying Portuguese Vinho Verde results to other wines.
- Observational associations rather than causal conclusions.

Checkpoint: explain useful findings and important limitations.

## 1.5 Key Findings and Conclusion

- Answer the research question using actual computed results.
- Summarize improvement over the baseline and remaining prediction errors.
- Keep all explanations and findings inside the notebook.
- Restart the kernel, run all cells in order, and save the outputs.
- Run `uv run verify` to check code style.
- Ensure another person can recreate the environment and locate the CSV.

## Immediate next step

Complete and review **notebook subsection 1.1.1 only**. Continue to **1.1.2**
after Arber understands the loading and inspection outputs.

## Dataset citation

Cortez, P., Cerdeira, A., Almeida, F., Matos, T., & Reis, J. (2009).
Wine Quality [Dataset]. UCI Machine Learning Repository.
https://doi.org/10.24432/C56S3T. CC BY 4.0.
