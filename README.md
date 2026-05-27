ETW2001 Assignment 3 — Group 44
Hooters Bankruptcy Analysis: A Data-Driven Business Case Study

 Overview
This project was completed as part of ETW2001 and examines the Chapter 11 bankruptcy filing of Hooters of America (March 31, 2025). Using publicly available historical stock data from Red Robin Gourmet Burgers (RRGB) as a comparable proxy, the team identifies and visualizes the key business challenges that led to Hooters' financial collapse — and proposes data-driven solutions.
The project consists of:

A Quarto report with written analysis and static R visualizations
An interactive Shiny dashboard for exploratory data analysis


Repository Structure
├── ETW2001_A3_G44_Quarto.qmd       # Main report (Quarto document)
├── ETW2001_A3_G44_Shiny.R          # Interactive Shiny dashboard
├── MacroTrends_Data_Download_RRGB.csv  # Dataset (Red Robin stock history)
└── README.md

 Dataset
Source: MacroTrends — Red Robin Gourmet Burgers (RRGB) Stock Price History
Coverage: 2003–2025 (daily OHLCV data, first 14 rows skipped as attribution header)
Fields used:
ColumnDescriptiondateTrading dateopenDaily open pricehighDaily high pricelowDaily low pricecloseDaily closing pricevolumeDaily trading volume
Red Robin was selected as a comparable because it operates in the same casual dining segment and faces similar pressures: declining foot traffic, rising costs, and brand repositioning challenges.

 Key Business Challenges Analysed
#ChallengeProxy Metric Used1Reduced Consumer DemandAnnual average closing price trend2Liquidity Crisis & High Debt BurdenYear-over-year % change in closing price3Inflation-Driven Cost PressureAnnual intraday price range (High − Low)4Cost Shocks vs. Investor ReturnsVolatility × Annual % change scatterplot5Operational Shortfalls & Reduced TrafficTotal annual trading volume

How to Run
Prerequisites
Install R and the following packages:
rinstall.packages(c("tidyverse", "lubridate", "readr", "scales", "viridis", "shiny"))
Quarto Report

Open ETW2001_A3_G44_Quarto.qmd in RStudio or VS Code with Quarto extension
Ensure MacroTrends_Data_Download_RRGB.csv is in the same directory
Render the document:

bash   quarto render ETW2001_A3_G44_Quarto.qmd
Or click Render in RStudio.
Shiny Dashboard

Open ETW2001_A3_G44_Shiny.R in RStudio
Ensure MacroTrends_Data_Download_RRGB.csv is in the working directory
Click Run App in RStudio, or run:

r   shiny::runApp("ETW2001_A3_G44_Shiny.R")
The dashboard includes four tabs:

Demand Trend — Average closing price over time
Cost Volatility — Annual price range (inflation proxy)
Volume Proxy — Total trading volume by year
Insights — Auto-generated strategic summary based on selected year range


Key Findings

Red Robin's stock price declined significantly from its peak, reflecting eroding investor and consumer confidence common across casual dining.
Sustained negative annual returns signal chronic cash generation issues, mirroring Hooters' $376M debt burden and near-zero borrowing capacity.
Rising volatility (2014–2020 peak) maps directly to inflation surges and supply chain shocks that compressed restaurant margins industry-wide.
High trading volumes during downturns indicate market concern rather than confidence — a pattern consistent with Hooters' deteriorating brand positioning.


Proposed Business Solutions

Menu Refresh — Introduce rotating limited-time specials to reignite customer interest
Cost Stabilisation — Lock in fixed-price supplier contracts; explore commodity hedging
Digital Engagement — App-based loyalty programs and social media activation
Investor Transparency — Regular earnings Q&As and simplified monthly KPI disclosures
Portfolio Rationalisation — Close the bottom 10% of underperforming locations and redeploy capital


Team
Group 44 — ETW2001

References

Bloomberg (2025). Hooters Files Bankruptcy in Texas as Brand Mulls Turnaround Plan. March 31, 2025.
MacroTrends. Red Robin Gourmet Burgers (RRGB) Stock Price History. https://www.macrotrends.net
