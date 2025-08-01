## Statistical Analysis & Tests

In this report, we explore correlations between lap times and all other variables, using F1 race data from **2018 to 2022**. Comparisons outside this period may be less reliable due to changes in regulations, technology, and track configurations.

We also acknowledge that:
- The dataset does **not include racer backgrounds** beyond race history.
- Using more advanced techniques (e.g., clustering, polynomial regression, multicollinearity checks) could strengthen conclusions.

# Exploratory & Statistical Analysis

## 1. Correlation Analysis
- **SpeedFL** shows the strongest (negative) correlation with LapTime: **-0.41**
- Other notable correlations:
  - SpeedI1: -0.30
  - Pressure: 0.30
  - TrackTemp: -0.29
  - LapNumber: -0.25
- Indicates moderate linear relationships, especially with speed-related variables.

## 2. LapTime vs Age
- Age groups with significant LapTime differences (ANOVA p = 0.00668).
- **Middle-aged drivers** (36+) differ significantly from **Younger groups**.
- Suggests age impacts driving performance, especially at older ages.

## 3. LapTime vs Experience
- Experienced drivers (≥ 4 years) have **significantly faster LapTimes**.
- T-test p-value ≈ **2.2e-16**; strong statistical evidence.
- Conclusion: More experience is strongly associated with better performance.

## 4. LapTime vs Pressure
- Drivers perform better under **low pressure (< 950 millibar)**.
- T-test p-value ≈ **2.2e-16**; statistically significant.
- Possible reason: Lower air resistance at lower pressure improves speed.

## 5. LapTime vs Team
- LapTime differs significantly across teams (ANOVA p < 2e-16).
- **Mercedes, Red Bull, and Ferrari** show competitive performance.
- 2021 had a noticeable drop in LapTimes across teams—potential external factors.

---
### Hypotheses Testing

| Hypothesis                                                                 | Test Type                          | P-value     |
|----------------------------------------------------------------------------|------------------------------------|-------------|
| All age groups have equal mean lap time                                   | ANOVA + pairwise t-test            | 0.00668     |
| Experienced and rookie drivers have equal mean lap time                   | Variance test + t-test             | 2.2e-16     |
| Events with low or standard pressure have equal mean lap time             | Variance test + t-test             | 2.2e-16     |
| All teams have equal mean lap time                                        | ANOVA + pairwise t-test            | 2.2e-16     |
| Different compounds result in equal lap times                             | ANOVA + pairwise t-test            | 2.2e-16     |
| Events with or without rain have equal mean lap time                      | Variance test + t-test             | 0.000435    |
| Lap time is not influenced by lap number                                  | Linear regression (coef. test)     | 2.2e-16     |
| Lap time distribution across countries is identical                       | Kruskal-Wallis test                | 2.2e-16     |
| No association between compound and stint in an event                     | Chi-squared test                   | 2.2e-16     |

---


✅ **Conclusion**:
- Strong evidence shows **speed**, **experience**, **pressure**, **team**, and **compound type** all influence LapTime.
- Results are statistically significant based on p-values.
- Further improvements can be made by incorporating more contextual variables and advanced modeling techniques.
