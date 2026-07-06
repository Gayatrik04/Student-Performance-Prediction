# Student-Performance-Prediction
---

## 1. Project Overview

This project analyzes student academic data to understand what drives exam performance and builds a machine learning model that predicts a student's likely exam score in advance.

- **What it is:** An end-to-end data analytics and machine learning pipeline — from raw data to a working prediction model — covering data cleaning, exploratory analysis, SQL-based business querying, and regression modeling.
- **Problem it solves:** Schools typically identify struggling students only after a poor result. This project turns existing academic data into an early-warning signal, so support can be targeted before an exam rather than after.
- **Who benefits:** Schools and teachers looking to identify at-risk students early; students and parents seeking clarity on what actually drives performance; and analysts/students building a portfolio project covering the full data science lifecycle.

---

## 2. Business Problem

- Schools need to identify students who may struggle academically **before** final exams, not after.
- Manually reviewing attendance, grades, and behavior across hundreds of students is time-consuming and inconsistent.
- This project uses data analysis and machine learning to support early intervention — flagging at-risk students automatically so schools can act sooner.

---

## 3. Objectives

- Analyze the factors affecting student performance.
- Identify the key drivers of exam scores.
- Build a predictive model that estimates a student's exam score.
- Generate business insights using SQL-based analysis.
- Support data-driven decision-making for schools and educators.

---

## 4. Dataset

| Detail | Description |
|---|---|
| **Source** | Simulated student performance dataset (educational analytics use case) |
| **Records** | 6,606 students (after cleaning) |
| **Features** | 19 predictor features + 1 target variable |
| **Target Variable** | `Exam_Score` (final exam score, 0–100 scale) |
| **Description** | Covers study behavior (hours studied, tutoring), attendance, family & school context (parental involvement, income, teacher quality), and lifestyle factors (sleep, physical activity) |

---

## 5. Project Workflow

```
Dataset
   ↓
Data Cleaning
   ↓
Exploratory Data Analysis
   ↓
SQL Analysis
   ↓
Feature Engineering
   ↓
Machine Learning
   ↓
Model Evaluation
   ↓
Prediction
```

---

## 6. Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Scikit-learn
- SQL (MySQL)
- Git & GitHub

---

## 7. Project Structure

```
Student-Performance-Prediction/
│
├── dataset/
├── notebooks/
├── sql/
├── image/
├── model/
├── README.md
└── requirements.txt
```

---

## 8. Exploratory Data Analysis

Analyses performed:

- Score distribution
- Attendance analysis
- Correlation analysis
- Study hours vs. exam score
- Feature relationships

| Score Distribution | Attendance vs. Exam Score |
|---|---|
| ![Score Distribution](Student_Performance_Predictions/image/Distribution_of_Exam_Scores.png) | ![Attendance vs Exam Score](Student_Performance_Predictions/image/Attendance_vs_Exam_Score.png) |

| Previous_score vs Exam_score vs. Exam Score | Correlation Heatmap |
|---|---|
| ![Hours Studied vs Exam Score](Student_Performance_Predictions/image/previous_score_exam_score.png) | ![Correlation Heatmap](Student_Performance_Predictions/image/corr.png) |

---

## 9. SQL Analysis

Business questions answered using SQL against the cleaned dataset:

- Top-performing students
- Attendance analysis
- Teacher quality impact
- Family income analysis
- Performance categorization

![Teacher Quality Analysis](Student_Performance_Predictions/image/performance_dashbaord.png)

---

## 10. Machine Learning

- **Model used:** Linear Regression
- **Train-test split:** 80% training / 20% test, fixed random seed for reproducibility
- **Feature encoding:** Categorical features (e.g. Teacher_Quality, Parental_Involvement) encoded numerically
- **Feature scaling:** Numeric features standardized using `StandardScaler`
- **Prediction process:** Scaled test features passed through the trained model to generate predicted `Exam_Score` values

![Actual vs Predicted Scores](Student_Performance_Predictions/image/performance_predicition.png)

---

## 11. Model Performance

| Metric | Value |
|---|---|
| R² Score | 0.79 |
| MAE | 0.66 |
| RMSE | 1.65 |

![Residual Plot](Student_Performance_Predictions/image/test_vs_pred.png)

---

## 12. Sample Prediction

| Student Profile | Predicted Score |
|---|---|
| Average Student | 70.76 |
| High Performer | 77.48 |
| At-Risk Student | 47.61 |

---

## 13. Key Insights

- Attendance has the strongest impact on exam performance.
- Study hours positively influence exam scores.
- Access to learning resources improves performance.
- Previous academic performance is a strong predictor.
- Tutoring sessions contribute to higher scores.

---

## 14. Business Recommendations

- Improve attendance monitoring.
- Provide targeted tutoring.
- Increase access to educational resources.
- Encourage parental involvement.
- Use predictions to identify at-risk students.

---

## 15. Future Improvements

- Compare multiple regression models.
- Hyperparameter tuning.
- Deploy the model with Streamlit.
- Add a Power BI dashboard.
- Automate the prediction pipeline.

---

## 16. How to Run the Project

1. Clone the repository.
   ```
   git clone https://github.com/<your-username>/Student-Performance-Prediction.git
   ```
2. Run the notebook or Python script in `Notebook/` or the project's main script.
3. Explore the SQL queries in `sql/`.

---

## 17. Contact

**[Gayatri kasbekar]**
- LinkedIn: [https://www.linkedin.com/in/gayatri-kasbekar-674a883a3/]
- GitHub: [https://github.com/Gayatrik04]
- Email: [gayatrikasbekar1311@gmail.com]
