FISC CITY DATA ANALYSIS DASHBOARD USING POWER BI
=====================================================

This project explores the financial statistics for U.S. cities using the FiSC (Fiscally Standardized Cities) database through the creation of an interactive Power BI dashboard. The dashboard allows users to explore revenue and spending patterns across cities to evaluate whether a city’s fiscal priorities align with their own.


OVERVIEW
-----------------------------------------------------
The FiSC City Dashboard is designed to help users understand how different U.S. cities allocate and collect funds.
By visualizing revenue sources, spending categories, and fiscal priorities, the dashboard provides an quick and easy view of each city’s financial landscape.

The report integrates multiple FiSC data tables into a single analytical model and enables users to:
- Explore revenue and expenditure breakdowns for each city.
- Compare fiscal patterns between different locations.
- Filter and navigate interactively for targeted analysis.


OBJECTIVES
-----------------------------------------------------
1. Build an interactive Power BI dashboard for visualizing city financial data.
2. Model relationships among multiple FiSC datasets to create a cohesive analytical view.
3. Enable users to explore both revenue and expenditure perspectives by city.
4. Support informed decision-making through intuitive, data-driven storytelling.


METHODOLOGY
-----------------------------------------------------
Dataset:
  - fisc_full_dataset_2021_update_v1.xlsx: city-level fiscal metrics on revenue and spending

Process:
  1. Imported FiSC datasets into Power BI and performed data cleaning.
  2. Created relational models linking city-level keys across tables.
  3. Constructed transitional tables to bridge data inconsistencies between datasets.
  4. Developed visuals showing revenue and spending trends by city, category, and time period.
  5. Added slicers, buttons, and navigation elements for interactive user exploration.
  6. Designed a cohesive visual layout emphasizing readability and usability.


ASSUMPTIONS
-----------------------------------------------------
- Only uses identified core FISC cities.
- Values and statistics are based upon city proper boundaries; does not include suburbs or metro areas.
- All values are listed on a per capita basis, unless specified otherwise.
- Population values are based upon the most recent recorded year (2022).


KEY FEATURES
-----------------------------------------------------
- Interactive Power BI report with drill-down capabilities.
- Unified data model linking multiple FiSC datasets.
- Dual-perspective visualizations for both revenue and spending.
- User-friendly filters and buttons for intuitive navigation.
- Designed for decision-makers, analysts, and individuals seeking insight into a city.


DEPENDENCIES
-----------------------------------------------------
Software: Power BI Desktop
Data Format: Excel (.xlsx)


HOW TO RUN
-----------------------------------------------------
1. Open FiSC_Cities.pbix in Power BI Desktop.
2. Ensure the dataset fisc_full_dataset_2021_update_v1.xlsx is available in the same directory.
3. Interact with the dashboard using slicers, buttons, and visual filters.


REFERENCES
-----------------------------------------------------
- FiSC Data: https://www.lincolninst.edu/data/fiscally-standardized-cities/access-fisc-database/
