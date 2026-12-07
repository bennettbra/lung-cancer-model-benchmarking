packages <- c("tidyverse", "tidymodels", "themis", "discrim", "glmnet", "MASS",
              "rpart", "ranger", "xgboost", "kernlab", "nnet", "kknn",
              "jsonlite", "rmarkdown", "knitr", "skimr", "kableExtra", "patchwork")
install.packages(setdiff(packages, rownames(installed.packages())),
                 repos = "https://cloud.r-project.org")
