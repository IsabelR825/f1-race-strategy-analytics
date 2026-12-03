# Formula 1 Race Strategy & Performance Analytics

## Project Overview

I started this project to combine my interests in statistics, data analytics, and Formula 1. Using data collected from the [OpenF1 API](https://openf1.org/), I began by analyzing the 2026 Mexico City Grand Prix.

The project looks at all 22 drivers and their respective constructors, with a focus on lap times, tire strategies, pit stop timing, and overall race performance.

My goal is to better understand how different race strategies relate to driver performance and race outcomes. While my initial analysis covers the entire grid, I also want to look more closely at the top three finishers and eventually expand the project to analyze performance throughout an entire season.

## Interactive Tableau Dashboard

I created an interactive dashboard in Tableau Public to explore and compare different aspects of the race.

[View the Interactive Dashboard](https://public.tableau.com:9443/views/2026MexicoCityGrandPrixStrategyAnalysis/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

![Race Strategy Dashboard](Dashboard%201.png)

The dashboard includes:

- **Race Results:** Final race positions, constructors, and the number of laps completed by each driver, including drivers who did not finish.
- **Race Pace Comparisons:** An interactive graph that allows users to select multiple drivers and compare their lap times throughout the race.
- **Tire Strategy:** A visualization of the tire compounds used by each driver and the length of their individual stints.
- **Pit Stop Timing:** A comparison of when each driver entered the pits throughout the race.

## Data Collection

I collected the race data through the OpenF1 API using Python's `requests` library and used `pandas` to organize the data into CSV files for further analysis and visualization.

The collected datasets include:

- **Drivers:** Driver information and constructor affiliations.
- **Laps:** Individual lap times and sector performance.
- **Stints:** Tire compounds and stint lengths.
- **Pit Stops:** Pit-lane events and timing information.
- **Session Results:** Final race classifications.
- **Constructors:** Driver-to-team relationships extracted from the drivers dataset.

The data collection script can be found in `scripts/data_download.py`, and the original datasets are stored in `data/raw/`.

## Tools & Technologies

- **Python:** Data collection and processing
- **Pandas:** Data cleaning and manipulation
- **Requests:** API integration
- **Tableau Public:** Interactive data visualization
- **Git & GitHub:** Version control and project documentation

## Future Development

### 1. Podium Finishers: Race Strategy Comparison

For the next stage of this project, I want to focus more specifically on the top three finishers of the 2026 Mexico City Grand Prix: Max Verstappen, Lewis Hamilton, and Kimi Antonelli.

I plan to use statistical methods to compare their lap-time consistency and examine how differences in tire management and pit stop timing may have contributed to their overall performance.

### 2. Kimi Antonelli: Road to the World Championship

I'm particularly interested in expanding this project to analyze Kimi Antonelli's performance throughout the 2026 season.

I want to explore whether his race strategies remained consistent throughout the season or whether they changed as he progressed toward winning the championship.

I would also like to compare his performance with that of his Mercedes teammate, George Russell, to better understand how race strategies and performance can differ between drivers within the same constructor.

### 3. Expanding the Analysis

As I continue working on this project, I plan to incorporate more statistical analysis and expand my Tableau visualizations to include comparisons across multiple Grand Prix events.

Eventually, I'd like to use historical race data to identify broader patterns in race strategy and explore how these patterns relate to driver performance.

## Data Source

[OpenF1 API](https://openf1.org/) — open-source API that provides Formula 1 timing and race session data.

## Running the Project

Install the required Python libraries:

```bash
python -m pip install pandas requests
```

Run the data collection script from the project directory:

```bash
python scripts/data_download.py
```

The downloaded data will be saved as CSV files in the `data/raw/` directory.
