library(dplyr)

df_old <- read.csv("./lapTimesAnalysis.csv")
head(df_old)

outliers <- boxplot(df_old$lapMilliseconds)$out
df_old <- df_old[!df_old$lapMilliseconds %in% outliers,]


raceYears <- unique(df_old[c("raceYear", "driverId")])
raceYears <- raceYears %>% arrange(driverId, raceYear) %>%
  group_by(driverId) %>%
  mutate(experience.numRaces = rank(raceYear))
df_old <- merge(df_old, raceYears)
head(df_old)
write.csv(df_old,"experienceAnalysis.csv")
