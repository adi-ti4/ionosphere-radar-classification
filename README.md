# ionosphere-radar-classification
Comparing Decision Tree, KNN and SVM classifiers in MATLAB on the ionosphere radar dataset

# Radar Signal Classification using MATLAB

## About
This project classifies radar returns from the ionosphere as "good" or "bad" using machine learning in MATLAB. It compares three classifiers: Decision Tree, K-Nearest Neighbours (KNN) and Support Vector Machine (SVM).

## Dataset
The `ionosphere` dataset that comes built into MATLAB. It has 351 radar returns with 34 features each.

## Method
1. Loaded the dataset and converted the labels to categorical.
2. Split the data into 70% training and 30% testing.
3. Trained a Decision Tree, KNN and SVM model.
4. Compared the models using test accuracy.

## Results
| Model | Test Accuracy |
|-------|---------------|
| Decision Tree | [your value]% |
| KNN | [your value]% |
| SVM | [your value]% |

![Model comparison](model_comparison.png)

## How to run
1. Open MATLAB (Statistics and Machine Learning Toolbox required).
2. Run `radar_classification.m`.

## Tools
MATLAB, Statistics and Machine Learning Toolbox
