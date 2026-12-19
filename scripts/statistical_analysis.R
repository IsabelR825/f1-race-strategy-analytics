
library(sandwich)

#load datasets
laps <- read.csv("data/processed/clean_laps.csv")
stints <- read.csv("data/raw/stints.csv")
pit <- read.csv("data/raw/pit.csv")

#combine lap and tire stint data
keys <- c("meeting_key", "session_key", "driver_number")
lap_keys <- c(keys, "lap_number")
stopifnot(!anyDuplicated(laps[lap_keys]))
race_data <- merge(laps, stints, by = keys)


race_data <- subset(race_data, lap_number >= lap_start &
                              lap_number <= lap_end)
#check that each original lap matches exactly one stint
stopifnot(nrow(race_data) == nrow(laps),
          !anyDuplicated(race_data[lap_keys]))

#identify laps with pit stops
pit_laps <- unique(pit[lap_keys])
pit_laps$pit_in <- TRUE
race_data <- merge(race_data, pit_laps, by = lap_keys, all.x = TRUE)

#identify unusually slow laps across the grid
lap_medians <- aggregate(lap_duration ~ lap_number, data = laps, FUN = median)
slow_laps <- lap_medians$lap_number[lap_medians$lap_duration > 90]

#remove pit laps, slow race-wide laps and other tire compounds
race_data <- subset(race_data, is.na(pit_in))
race_data <- subset(race_data, !(lap_number %in% slow_laps))
race_data <- subset(race_data, compound %in% c("SOFT", "MEDIUM"))

#calculate tire age and convert categorical variables to factors
race_data$tire_age <- race_data$tyre_age_at_start +
                      race_data$lap_number - race_data$lap_start
race_data$compound <- factor(race_data$compound,
                             levels = c("MEDIUM", "SOFT"))
race_data$driver <- factor(race_data$driver_number)
race_data <- race_data[order(race_data$driver_number,
                            race_data$lap_number), ]

print(nrow(race_data))
print(table(race_data$compound))
print(slow_laps)

#compare average lap times and consistency by driver
average_times <- aggregate(lap_duration ~ full_name, data = race_data,
                           FUN = mean)
consistency <- aggregate(lap_duration ~ full_name, data = race_data,
                         FUN = sd)
lap_counts <- aggregate(lap_duration ~ full_name, data = race_data,
                        FUN = length)
names(average_times)[2] <- "mean_lap_time"
names(consistency)[2] <- "lap_time_sd"
names(lap_counts)[2] <- "laps_analyzed"
driver_stats <- merge(average_times, consistency, by = "full_name")
driver_stats <- merge(driver_stats, lap_counts, by = "full_name")
print(driver_stats)

#fit a baseline model without tire variables
model1 <- lm(lap_duration ~ driver + lap_number, data = race_data)

#tire age and compound
model2 <- lm(lap_duration ~ driver + lap_number + tire_age + compound,
             data = race_data)

#lap number as a factor to allow each lap its own effect
model3 <- lm(lap_duration ~ driver + factor(lap_number) +
             tire_age + compound, data = race_data)

#compare r squared values
print(summary(model1)$r.squared)
print(summary(model2)$r.squared)
print(summary(model3)$r.squared)
print(summary(model3))

#clustered standard errors
#laps from the same driver may be related, so ordinary standard errors
#may be misleading
#using the number of drivers minus one for inference
cluster_results <- function(model, data) {
  covariance <- vcovCL(model, cluster = data$driver,
                       type = "HC1", cadjust = TRUE)
  standard_errors <- sqrt(diag(covariance))
  degrees_freedom <- nlevels(droplevels(data$driver)) - 1
  estimates <- coef(model)
  critical_value <- qt(0.975, degrees_freedom)
  lower <- estimates - critical_value * standard_errors
  upper <- estimates + critical_value * standard_errors
  t_values <- estimates / standard_errors
  p_values <- 2 * pt(-abs(t_values), degrees_freedom)
  results <- data.frame(estimate = estimates, lower = lower,
                        upper = upper, p_value = p_values)
  print(results[c("tire_age", "compoundSOFT"), ])
}

#report adjusted confidence intervals and p values
cluster_results(model2, race_data)
cluster_results(model3, race_data)
print(summary(model3)$adj.r.squared)
print(sqrt(mean(residuals(model3)^2)))

#checking regression assumptions
par(mfrow = c(2, 2))
plot(model3)

#correlation between consecutive retained residuals for each driver
residual_groups <- split(residuals(model3), race_data$driver)
residual_correlations <- sapply(residual_groups, function(x) {
  if (length(x) > 2) {
    return(cor(head(x, -1), tail(x, -1)))
  }
  return(NA_real_)
})
print(median(residual_correlations, na.rm = TRUE))

#here checking whether results change when individual slow laps are removed
sensitivity_data <- subset(race_data, lap_duration < 90)
sensitivity_model <- update(model3, data = sensitivity_data)
cluster_results(sensitivity_model, sensitivity_data)
