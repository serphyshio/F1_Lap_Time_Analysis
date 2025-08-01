## Statistical Analysis & Tests

In this report, we explore correlations between lap times and all other variables, using F1 race data from **2018 to 2022**. Comparisons outside this period may be less reliable due to changes in regulations, technology, and track configurations.

We also acknowledge that:
- The dataset does **not include racer backgrounds** beyond race history.
- Using more advanced techniques (e.g., clustering, polynomial regression, multicollinearity checks) could strengthen conclusions.

# Exploratory & Statistical Analysis

## Overall Correlation Analysis
- **SpeedFL** shows the strongest (negative) correlation with LapTime: **-0.41**
- Other notable correlations:
  - SpeedI1: -0.30
  - Pressure: 0.30
  - TrackTemp: -0.29
  - LapNumber: -0.25
- Indicates moderate linear relationships, especially with speed-related variables.

## 1. LapTime vs Age
- Age groups with significant LapTime differences (ANOVA p = 0.00668).
- **Middle-aged drivers** (36+) differ significantly from **Younger groups**.
- Suggests age impacts driving performance, especially at older ages.

## 2. LapTime vs Experience
- Experienced drivers (≥ 4 years) have **significantly faster LapTimes**.
- T-test p-value ≈ **2.2e-16**; strong statistical evidence.
- Conclusion: More experience is strongly associated with better performance.

## 3. LapTime vs Pressure
- Drivers perform better under **low pressure (< 950 millibar)**.
- T-test p-value ≈ **2.2e-16**; statistically significant.
- Possible reason: Lower air resistance at lower pressure improves speed.

## 4. LapTime vs Team
- LapTime differs significantly across teams (ANOVA p < 2e-16).
- **Mercedes, Red Bull, and Ferrari** show competitive performance.
- 2021 had a noticeable drop in LapTimes across teams—potential external factors.

## 5. LapTime vs Tyre Compound
- **Medium** tyre compound used most, followed by **Hard** and **Soft**.
- ANOVA test p-value < 2e-16 → **Significant differences** in LapTime across compounds.
- Pairwise t-tests show most compound pairs have **significantly different** mean LapTimes.
- Exceptions (p > 0.05): Hard–Hypersoft, Hard–Medium, Medium–Hypersoft, Soft–Hypersoft, Ultrasoft–Hypersoft.
- Tyre compound strongly influences LapTime, but some compounds perform similarly.

## 6. LapTime vs Rainfall
- Majority of races occurred in **dry conditions**.
- Initial t-test comparing `No Rain` vs `Rain`: p = 0.9996 → **No significant difference** (unexpected).
- Reversed test (Rain > No Rain): p = 0.000435 → Significant difference found.
- **Conclusion**: LapTime is **longer in rainy conditions**, supporting the idea that rain reduces speed.
- Note: Small sample size during rain could affect result reliability.

## 7. LapTime vs Lap Number
- Analysis of **Singapore GP 2019** shows spikes in LapTime due to **pit stops**.
- Median LapTime vs LapNumber shows strong negative correlation: **-0.94**.
- Linear regression:
  - Adjusted R² ≈ **0.06**, p < 0.05 → Statistically significant but low explanatory power.
- Suggests **LapNumber impacts LapTime**, but non-linear models may be more appropriate.

## 8. LapTime vs Country
- Significant variation in **median LapTime** across countries.
- Q-Q plot indicates LapTime is **not normally distributed**.
- Kruskal-Wallis test p < 0.05 → Rejects null hypothesis.
- Country significantly affects LapTime; track and environmental factors likely play a role.

## 9. Compound vs Stint
- Higher stint numbers associated with increased use of **Soft** tyres.
- **Soft tyres** provide better grip but wear out faster → More pit stops required.
- Chi-squared test p < 0.05 → **Statistically significant** association.
- Tyre compound selection influences race strategy (stint frequency).


---
### Hypotheses Testing Summary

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
- Results are statistically significant based on p-values.
- Our multi-variable regression model suggests that SpeedI2 is the most powerful and robust predictor of LapTime.
- Further improvements can be made by incorporating more contextual variables and advanced modeling techniques.
