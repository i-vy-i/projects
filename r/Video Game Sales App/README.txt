GLOBAL VIDEO GAME SALES ANALYSIS USING SHINY AND PLOTLY
=====================================================

This project explores global video game sales trends across publishers and years presented as an interactive web application built with R Shiny and Plotly. The app visualizes sales data from a CSV dataset and allows users to dynamically filter, search, and inspect publisher-specific sales patterns.


OVERVIEW
-----------------------------------------------------
The Global Video Game Sales App provides an interactive visualization of worldwide game sales data. Users can filter the dataset by Publisher, Year, and Global Sales volume, enabling focused exploration of specific companies or time periods.

Each data point represents a single game, showing its release year and total global sales (in millions). Hovering over a point displays additional details including the game title, publisher, year, and sales value.

The visualization uses randomly assigned colors to distinguish publishers and employs WebGL rendering to handle large datasets efficiently.


OBJECTIVES
-----------------------------------------------------
1. Create an interactive visualization of global video game sales.
2. Allow dynamic filtering by:
   - Publisher (multi-select)
   - Year (range slider)
   - Global Sales (range slider)
3. Provide detailed hover tooltips showing game name, publisher, year, and sales.
4. Enable scalable visualization with hundreds of publishers using Plotly’s scattergl engine.
5. Present a clean and user-friendly interface using R Shiny.


METHODOLOGY
-----------------------------------------------------
Dataset:
- games.csv: global video game sales dataset

Pipeline:
1. Load and clean dataset (remove rows with missing values).
2. Assign each publisher a unique, randomly generated color.
3. Build Shiny UI with sidebar controls (publisher, year, and sales range) and a main Plotly scatterplot panel.
4. Implement server logic to dynamically filter data based on user selections.
5. Plotly scatterplot (type = "scattergl") displays:
   - X-axis: Year
   - Y-axis: Global Sales (millions)
   - Color: Publisher
   - Tooltip: Game title, publisher, year, and sales


KEY FEATURES
-----------------------------------------------------
- Interactive filtering: Multi-select publishers and adjust numeric sliders in real time.
- Hover details: Instantly view the game title and sales info.
- Dynamic scaling: Handles thousands of records smoothly using WebGL rendering.
- Custom axis styling: Bold, enlarged axis titles for readability.
- Legend control: Option to show or hide the legend to declutter the view.


DEPENDENCIES
-----------------------------------------------------
R Version: 4.x or later
Required R Packages:
- shiny
- plotly
- dplyr
- grDevices (built-in, used for color generation)

Install them using:
install.packages(c("shiny", "plotly", "dplyr"))


HOW TO RUN
-----------------------------------------------------
1. Ensure games.csv, video_game_sales.txt (app code), and the R file are in the same working directory.
2. Open RStudio or a terminal and run:
   shiny::runApp("video_game_sales_app.R") or click "Run App" in R Studio
   or, if your code is in a .txt file:
   source("video_game_sales.txt")
3. The app will launch in your default web browser at:
   http://127.0.0.1:xxxx (port assigned automatically).
4. Use the filters to explore different publishers and time periods interactively.
