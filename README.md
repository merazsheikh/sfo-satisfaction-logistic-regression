# SFO Airport Passenger Satisfaction — Logistic Regression

A logistic regression model on 3,651 passenger survey records from San Francisco International Airport (2012), identifying drivers of overall satisfaction.

## Context

Completed as coursework for Kingston University's MSc Data Science programme (CI7330 Data Analytics & Visualisation, Coursework 2).

**Individual project.**

**My contribution:** Full solo project — descriptive statistics, visualization, logistic regression modeling, model selection via backward elimination and AIC comparison, and report writing.

## Project overview

The client (SFO) requested a concise report identifying what drives passenger satisfaction and a predictive model they can use for future analysis. The analysis covers:

- Descriptive statistics for each variable appropriate to its distribution
- A visualization of wait time and destination type (domestic vs international) highlighting satisfaction outcomes
- A logistic regression model with all predictors
- A selected "best" model chosen via backward elimination

## Variables

- `good` — binary outcome (1 = positive rating, 0 = not good)
- `dirty` — count of dirty locations noticed
- `wait` — hours spent at the airport
- `lastyear` — number of flights from SFO in the previous 12 months
- `usa` — destination type (1 = USA, 0 = international)

## Methodology — backward elimination

Three candidate models were compared:

| Model | Predictors | AIC |
|-------|-----------|-----|
| Model 1 | dirty + wait + lastyear + usa | 4893.52 |
| Model 2 | dirty + wait + usa | 4891.99 |
| **Model 3 (selected)** | dirty + wait | 4890.51 |

Starting from the full model, non-significant predictors (`lastyear`, then `usa`) were removed one at a time. AIC decreased with each removal.

**Model selected: Model 2 (dirty + wait + usa)** — despite Model 3 having the lowest AIC, Model 2 was retained because `usa` has stakeholder interpretive value (SFO needs to understand domestic vs international satisfaction patterns). The AIC difference between them is small (~1.5 units), and interpretability was judged more important than marginal statistical fit.

## Key findings

- **Cleanliness is the strongest satisfaction driver.** Each additional dirty location reduces the odds of a positive rating by e^(-0.83) ≈ 56% (p < 0.001).
- **Wait time matters, but less.** Each additional hour reduces satisfaction log-odds by 0.075 (p < 0.001).
- **Flight destination and frequency don't matter statistically** — `usa` (p = 0.47) and `lastyear` (p = 0.49) were both non-significant.
- **Domestic passengers are more wait-sensitive than international.** Unsatisfied domestic passengers had 2.99 hr average wait vs 2.69 hr for satisfied. International passengers showed almost no satisfaction-wait gap (2.43 vs 2.38 hr), suggesting international travellers expect and plan for delays.

## Recommendations for SFO

1. Invest in cleanliness — the strongest satisfaction lever
2. Focus wait-time improvements on domestic terminals specifically
3. Don't bother with loyalty schemes for frequent flyers as a satisfaction intervention — frequency doesn't correlate with satisfaction

## Files

- `report.pdf` — full coursework report with statistics, visualization, model outputs, and selection rationale

## Tech

R · glm · Backward Elimination · AIC · Logistic Regression