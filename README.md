# Lung Cancer Diagnosis Prediction & Model Benchmarking

**R · Statistical learning · Imbalanced classification · Nested cross-validation**

UNC–Chapel Hill | STOR 320: Methods of Data Science | Group 7 | Fall 2026

## Overview

This team project examines whether additional predictors and more complex machine learning models improve upon simple baselines in a lung cancer dataset of 220,632 records from 25 countries. We evaluate ranking performance, classification thresholds and hypothetical review workload rather than relying on accuracy alone.

[Final report (HTML)](docs/index.html) · [Full analysis code](Final_Paper_All_Analyses.Rmd) · [Exploratory data analysis](EDA.Rmd)

The HTML report can be downloaded and opened locally in a browser. If GitHub Pages is enabled for the `docs/` folder, it can also be viewed as a website.

## Key findings

### 1. Recorded lung cancer diagnosis

Only 4.06% of records had a recorded diagnosis. Predicting no diagnosis for every record would therefore produce about 96% accuracy while identifying none of the diagnoses.

- Compared 43 classification configurations across 18 approaches using five-fold cross-validation on 20,000 development records. The historical run included unsuccessful fits; see the report for eligibility details.
- On 44,128 reserved records, smoking-based prioritization and LASSO each identified 301 recorded diagnoses versus 152 for one fixed random ordering, with each approach reviewing 4,412 records (10%).
- Additional experiments compared 36 sampling configurations and 26 predictor configurations. The retained 12-input logistic model found 81.8% of recorded diagnoses but flagged 60.5% of assessment records; more complexity yielded little practical improvement over smoking status.

![Review workload at four detection targets](figures/figure_02.png)

### 2. Recorded early-detection status

Among 7,168 diagnosed development records, we evaluated 16 model families and 41 settings using country-held-out nested cross-validation (five outer groups, three inner groups) and a secondary random-fold comparison. The positive outcome was the recorded `Early_Detection = No` flag.

Healthcare-access-only logistic regression achieved 76.3% accuracy, ROC AUC 0.668 and Brier score 0.17565 in the country-held-out comparison. None of the full model families meaningfully improved probability accuracy over this benchmark.

![Probability error compared with healthcare access](figures/figure_04.png)

## Methodology

Data quality auditing; leakage-aware predictor eligibility; feature engineering and preprocessing within model fits; logistic regression, regularization, random forests, boosting, SVMs and other classifiers; resampling and threshold selection; baseline comparisons; uncertainty and workload analysis. Q1 and Q2 use different outcomes, assessment designs and metrics; see the paper for exact procedures.

## Repository guide

| File or folder | Purpose |
|---|---|
| `Final_Paper_All_Analyses.Rmd` | Combined Q1/Q2 model fitting and evaluation |
| `Final_Paper_Final.Rmd` | Editable final paper using saved tables and figures |
| `EDA.Rmd` | Earlier exploratory analysis; includes experiments not retained in final paper |
| `docs/index.html` | Submitted rendered report |
| `tables/`, `figures/` | Report assets recovered from the submitted HTML |
| `paper_style.css` | Original report styling |
| `install_packages.R` | Install R dependencies |
| `VALIDATION.txt` | Original team validation notes |

## Reproduce the analysis

1. Install R and RStudio (with Pandoc available).
2. Obtain the dataset from the [Kaggle listing used in the project](https://www.kaggle.com/datasets/aizahzeeshan/lung-cancer-risk-in-25-countries). The project also attributes the source to [Ankush Panday's dataset](https://www.kaggle.com/datasets/ankushpanday1/lung-cancer-risk-and-trends-across-25-countries).
3. Put the CSV in the repository root as `lung_cancer_prediction_dataset.csv`. The original supplied file has SHA-256 `b226723450712a3becad6a0449bb62334d168ec97dc28e60e080f6daeb7aac1f`. The data are excluded from version control pending confirmation of redistribution rights.
4. From the repository root, run `source("install_packages.R")` in R, then `rmarkdown::render("Final_Paper_All_Analyses.Rmd")`. The full model search is computationally substantial and generates `question1_results/` and `question2_results/`.
5. To rebuild the presentation paper separately, run `rmarkdown::render("Final_Paper_Final.Rmd")`. This uses the included snapshot tables and figures, not newly fitted models. The optional EDA can be rendered with `rmarkdown::render("EDA.Rmd", output_format = "html_document")`.

The 12 included CSV tables were reconstructed from displayed HTML cells, so they preserve the published rounded values, not the original full-precision intermediate files. The four PNGs were extracted directly from embedded images. The original team's validation used saved fits for long model-fitting steps; a fresh end-to-end refit and paper rebuild have not been verified for this repository. Package versions and availability can change results, including previously unavailable nearest-neighbor fits. The original reference-results files and session logs were not included in this portfolio package.

## Limitations

The clinical provenance, observation dates and sampling design of the source data are unverified. The models predict recorded labels, not future disease risk or clinically established delayed diagnosis. Review limits are hypothetical; the results do not establish actual clinical performance or savings. Model selection was exploratory and requires independent validation. These findings are not clinical recommendations.

## Contributors

Group 7, STOR 320, UNC–Chapel Hill. This is a collaborative academic project. Brandon Bennett's portfolio emphasis is the Question 1 model benchmarking, threshold evaluation and interpretation. The Question 2 work and the final paper are credited to the group. See the original EDA for team roles.
