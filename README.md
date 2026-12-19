# Formula 1 Race Strategy & Performance Analytics

## Project Overview

This project explores Formula 1 race performance and strategy using data from the 2026 Mexico City Grand Prix. I've always been interested in Formula 1 and wanted to use what I've learned as a statistics student to better understand how tire strategy and lap-time consistency relate to race performance.

I started with an exploratory analysis of all 22 drivers before moving into statistical modeling to take a closer look at tire degradation and the differences between tire compounds.

## Tools Used

- **Python:** API requests, data collection and cleaning
- **R:** Statistical analysis and regression modeling
- **Tableau:** Data visualization
- **Git & GitHub:** Version control and documentation

## Data Collection and Preparation

Race data was collected through the [OpenF1 API](https://openf1.org/) using Python's `requests` library and organized into CSV files using `pandas`.

The datasets include driver information, individual lap times, tire stints, pit stops and final race results.

For the statistical analysis, I combined the lap and tire stint datasets to calculate the age of each tire set. I also excluded pit-stop laps and unusually slow race-wide laps to reduce the influence of race interruptions on the results.

The final dataset used for statistical modeling included 1,099 lap observations:

- 835 soft tire laps
- 264 medium tire laps

## Exploratory Data Analysis & Tableau Dashboard

I created an interactive Tableau dashboard to explore race performance and strategy across all 22 drivers. I wanted to better understand how teams approached the race and how their strategies differed from one another.

The dashboard includes:

- Tire compound selection and stint lengths
- Pit-stop frequency and timing
- Lap-time performance throughout the race
- Driver consistency and final race results

The dashboard allows users to visually compare drivers and explore differences in race strategy. It also served as a starting point for my statistical analysis, where I took a closer look at the relationship between tire age and lap performance.

[View Interactive Dashboard](https://public.tableau.com/app/profile/isabel.rosero/viz/2026MexicoCityGrandPrixStrategyAnalysis/Dashboard1)

![Formula 1 Race Strategy Dashboard](Dashboard%201.png)

## Statistical Analysis

After completing the exploratory analysis, I wanted to look beyond the visualizations and see whether there was a statistically significant relationship between tire age, tire compound and lap duration.

I used descriptive statistics to compare average lap times and consistency across drivers. I then developed three multiple linear regression models:

| Model | Explanatory Variables | R² |
|---|---|---:|
| Model 1 | Driver and lap number | 0.6508 |
| Model 2 | Driver, lap number, tire age and compound | 0.6929 |
| Model 3 | Driver and lap fixed effects, tire age and compound | 0.7451 |

The final model allowed each race lap to have its own effect rather than assuming that race progression followed a linear trend. I also used clustered standard errors by driver since lap times from the same driver aren't necessarily independent of one another.

The final model had an adjusted R² of 0.7245 and an in-sample RMSE of 0.616 seconds.

### Key Findings

| Variable | Estimated Coefficient | 95% Confidence Interval | p-value |
|---|---:|---|---:|
| Tire age | +0.0238 | (0.0136, 0.0340) | 0.000083 |
| Soft vs. medium tires | -0.1583 | (-0.3610, 0.0443) | 0.1191 |

- Each additional lap of tire age was associated with an estimated 0.0238-second increase in lap duration while holding the other variables constant.
- Soft tires had lower estimated lap times than medium tires, but the difference wasn't statistically significant in the final model.
- Max Verstappen had the fastest average lap time in the filtered dataset, while Charles Leclerc had the lowest lap-time variability among drivers with multiple retained laps.

I also performed a sensitivity analysis by removing individual laps with durations of 90 seconds or more. The relationship between tire age and lap duration remained statistically significant and the estimated coefficient changed only slightly.

One of the more interesting findings was that the apparent advantage of soft tires was statistically significant in Model 2 but not in Model 3. This showed how accounting for race conditions differently can affect the conclusions drawn from the same dataset.

## Limitations

Since this analysis only looks at one Grand Prix, the results won't necessarily apply to other races or circuits. There are also factors such as fuel load and traffic that aren't directly accounted for in the models.

The regression diagnostics showed some departures from normality and constant error variance. Clustered standard errors were used to address some of these concerns, though the results should still be interpreted as associations rather than causal relationships.

## Repository

- `data/` — Raw and processed race datasets
- `scripts/` — Python and R scripts used for data preparation and analysis

The full statistical analysis can be found in [statistical_analysis.R](scripts/statistical_analysis.R).

## Next Steps

I'd like to eventually apply this analysis to a few other Grand Prix races to see whether the relationship between tire age and lap performance remains consistent across different circuits.
