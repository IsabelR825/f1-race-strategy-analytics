import pandas as pd

#load datasets
laps = pd.read_csv("data/raw/laps.csv")
drivers = pd.read_csv("data/raw/drivers.csv")

#add driver names and teams to laps
laps = laps.merge(
    drivers[["driver_number", "full_name", "team_name"]], 
    on="driver_number", 
    how="left"
)

#remove laps with missing lap durations
laps = laps.dropna(subset=["lap_duration"])

#flag laps affected by red flags
laps["red_flag_lap"] = laps["lap_number"].isin([45, 46])

#exclude red flag laps and pit-out laps
clean_laps = laps[
    (laps["red_flag_lap"] == False) &
    (laps["is_pit_out_lap"] != True)
].copy()

print("Total valid laps:", len(laps))
print("Laps remaining after cleaning", len(clean_laps))
print(clean_laps[[
    "full_name",
    "team_name",
    "lap_number",
    "lap_duration"
]].head())

# calculate lap time statistics for each driver
driver_stats = clean_laps.groupby(
    ["driver_number", "full_name", "team_name"]
)["lap_duration"].agg(["mean", "median", "std", "count"]).reset_index()

# renaming columns for readability
driver_stats = driver_stats.rename(columns={
    "mean": "avg_lap_time",
    "median": "median_lap_time",
    "std": "lap_consistency",
    "count": "laps_analyzed"
})

print("\nDriver performance statistics:")
print(driver_stats.head())

# saving processed datasets for Tableau
clean_laps.to_csv("data/processed/clean_laps.csv", index=False)
driver_stats.to_csv("data/processed/driver_stats.csv", index=False)

print("\nProcessed datasets saved successfully!")

stints = pd.read_csv("data/raw/stints.csv")

#adding driver names and teams to stints

stints = stints.merge(
    drivers[["driver_number", "full_name", "team_name"]],
    on="driver_number",
    how="left"
)

#previewing tire stint data
print("\nTire stint data:")
print(stints.head())
print("\nStint columns:")
print(stints.columns.tolist())


stints["stint_length"] = stints["lap_end"] - stints["lap_start"] + 1

# preview tire strategies
print("\nTire strategy data:")
print(stints[[
    "full_name",
    "stint_number",
    "compound",
    "lap_start",
    "lap_end",
    "stint_length"
]].head(15).to_string(index=False))

stints.to_csv("data/processed/tire_strategy.csv", index=False)

print("\nTire strategy dataset saved successfully!")

#pit stop data

pit = pd.read_csv("data/raw/pit.csv")

# Add driver names and teams
pit = pit.merge(
    drivers[["driver_number", "full_name", "team_name"]],
    on="driver_number",
    how="left"
)

# Preview pit stop data
print("\nPit stop data:")
print(pit.head())

print("\nPit stop columns:")
print(pit.columns.tolist())

#saving pit stop data
pit.to_csv("data/processed/pit_stops.csv", index=False)

print("\nPit stop dataset saved!")

#load race results
results = pd.read_csv("data/raw/session_result.csv")

#add driver names and teams
results = results.merge(
    drivers[["driver_number", "full_name", "team_name"]],
    on="driver_number",
    how="left"
)

print("\nRace results:")
print(results[[
    "full_name",
    "team_name",
    "position",
    "dnf",
    "dns",
    "dsq"
]].sort_values("position").to_string(index=False))

#save race results
results.to_csv("data/processed/race_results.csv", index=False)

print("\nRace results dataset saved successfully!")