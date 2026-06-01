\# 🚢 Model Evaluation Stability: Cross-Validation vs. Single Split



An empirical statistical study demonstrating the variance in machine learning model evaluation techniques using R.



\## 📌 Project Overview

\[cite\_start]The objective of this project is to answer a core statistical question: \*\*Does 10-Fold Cross-Validation produce more stable model accuracy estimates than a Single Train-Test Split?\*\* \[cite: 36]



\[cite\_start]Using the Titanic dataset \[cite: 47]\[cite\_start], we built a Logistic Regression model to predict passenger survival\[cite: 52]. Rather than focusing purely on model accuracy, this project focuses on \*\*evaluation stability\*\*. \[cite\_start]We executed a 50-iteration simulation to capture the variance of accuracy scores across different random seeds\[cite: 149].



\### 🔬 Key Findings

\* \[cite\_start]\*\*Single Split Variance:\*\* 8.85 × 10⁻⁴ \[cite: 155]

\* \[cite\_start]\*\*10-Fold CV Variance:\*\* 6.56 × 10⁻⁶ \[cite: 156]

\* \[cite\_start]\*\*Conclusion:\*\* Statistical proof via an F-Test (F = 134.95, p < 0.0001) confirms that the variance of a single split is 135x larger than 10-Fold Cross-Validation\[cite: 42]. 



\## 🛠️ Methodology \& Tech Stack

\* \*\*Language:\*\* R

\* \*\*Libraries:\*\* `caret`, `dplyr`, `titanic`, `ggplot2`

\* \[cite\_start]\*\*Techniques:\*\* Logistic Regression, 10-Fold Cross Validation, Monte Carlo Simulation (50 iterations), F-Tests, Shapiro-Wilk Normality Tests\[cite: 27, 30].



\## 📂 Repository Structure

The project is modularized into four distinct analytical phases:



1\. \[cite\_start]\*\*`member1\_data\_preparation.R`\*\*: Extracts features (Pclass, Sex, Age), handles missing data (177 rows removed), and converts categoricals to factors\[cite: 67, 70, 73].

2\. \[cite\_start]\*\*`member2\_descriptive\_analysis.R`\*\*: Generates EDA visualizations, including Mosaic plots justifying predictor selection based on differential survival rates\[cite: 110, 115].

3\. \[cite\_start]\*\*`member3\_predictive\_simulation.R`\*\*: Fits the GLM (Logistic Regression) yielding \~79% accuracy, calculates Odds Ratios, and executes the 50-iteration variance simulation\[cite: 121, 143, 149].

1. [cite_start]**`member1_data_preparation.R`**: Extracts features (Pclass, Sex, Age), handles missing data (177 rows removed), and converts categoricals to factors[cite: 67, 70, 73].

2. [cite_start]**`member2_descriptive_analysis.R`**: Generates EDA visualizations, including Mosaic plots justifying predictor selection based on differential survival rates[cite: 110, 115].

3. [cite_start]**`member3_predictive_simulation.R`**: Fits the GLM (Logistic Regression) yielding ~79% accuracy, calculates Odds Ratios, and executes the 50-iteration variance simulation[cite: 121, 143, 149].

4. [cite_start]**`member4_inferential_analysis.R`**: Validates normality (Q-Q plots & Shapiro-Wilk) and performs the F-Test to mathematically prove the variance reduction[cite: 164, 181].



## 📊 Visual Highlights

* ![Density Plot](Outputs/165cb79f-96c8-4d06-a70e-05f3fc324534.png)

* ![Mosaic Plot](Outputs/fbd28f66-849c-4164-9827-cca077840ebb.png)

* ![Stability Comparison](Outputs/fe8fa70c-9795-404f-9bb4-50f2a737e956.png)

* ![Variance Comparison Boxplot](Outputs/d68e906d-d055-404d-b56e-642c6543215b.png)
