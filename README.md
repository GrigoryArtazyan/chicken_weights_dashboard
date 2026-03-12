# Chicken Weights Dashboard

![chicken_image](images/chicken_image.png)

A Shiny dashboard for exploring the ChickWeight dataset from R's `datasets` package. Visualize chick body weight over time across different experimental diets.

**Deployed application:** [Add your Posit Cloud URL here after deployment]

## Features

- **Inputs:** Diet selector (checkbox group) and time range slider
- **Reactive calculation:** Filtered dataframe based on selected diets and time range
- **Outputs:** Summary value boxes (mean weight, number of chicks, max weight), growth plot, and data table

## Installation

Install the required R packages:

```r
install.packages(c("shiny", "ggplot2", "dplyr", "DT"))
```

Or run the provided install script:

```r
source("install.R")
```

## Running Locally

From the project directory in R or RStudio:

```r
shiny::runApp()
```

Or from the command line:

```bash
R -e "shiny::runApp()"
```

## Data

The dataset is stored in `data/chick_weight.csv`. It was extracted from `datasets::ChickWeight` using `scripts/save_chickweight.R`. To regenerate the data:

```r
source("scripts/save_chickweight.R")
```

## Deploying to Posit Cloud

1. Install the `rsconnect` package:

```r
install.packages("rsconnect")
```

2. Connect to your Posit Connect Cloud account (one-time setup):

```r
rsconnect::setAccountInfo(
  name = "<your-account-name>",
  token = "<your-token>",
  secret = "<your-secret>"
)
```

3. Deploy the application:

```r
rsconnect::deployApp(
  appDir = ".",
  appName = "chicken-weights-dashboard"
)
```

4. Add the deployed application URL to the "Deployed application" link above and to your GitHub repository's About section.

## manifest.json

The `manifest.json` file specifies R package dependencies for Posit Cloud deployment. If you add or change packages, regenerate it from the project directory:

```r
rsconnect::writeManifest()
```

Then commit and push the updated `manifest.json` to GitHub.
