# 1. Load libraries
library(shiny)
library(tidyverse)
library(lubridate)
library(readr)
library(scales)         # for formatting
library(viridis)        # better color schemes

# 2. Data Preparation
df_price <- read_csv(
  "MacroTrends_Data_Download_RRGB.csv", skip = 14,
  col_types = cols(
    date   = col_date(),
    open   = col_double(),
    high   = col_double(),
    low    = col_double(),
    close  = col_double(),
    volume = col_double()
  )
) %>%
  mutate(Year = year(date)) %>%
  filter(Year > 2002) %>%
  group_by(Year) %>%
  summarise(
    AveragePrice     = mean(close, na.rm = TRUE),
    TotalVolume      = sum(volume, na.rm = TRUE),
    Volatility       = max(high, na.rm = TRUE) - min(low, na.rm = TRUE),
    AnnualPctChange  = (last(close) / lag(last(close)) - 1) * 100,
    .groups = "drop"
  )

# 3. UI Definition
ui <- fluidPage(
  titlePanel("📈 Hooters Financial Trends Dashboard"),
  sidebarLayout(
    sidebarPanel(
      sliderInput(
        "yearRange",
        "Select Year Range:",
        min = min(df_price$Year),
        max = max(df_price$Year),
        value = c(2015, 2024),
        step = 1
      )
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("📊 Demand Trend", plotOutput("plotDemand")),
        tabPanel("📉 Cost Volatility", plotOutput("plotVolatility")),
        tabPanel("📦 Volume Proxy", plotOutput("plotVolume")),
        tabPanel("🔍 Insights", htmlOutput("insightsText"))
      )
    )
  )
)

# 4. Server Logic
server <- function(input, output, session) {
  data_filt <- reactive({
    df_price %>%
      filter(Year >= input$yearRange[1], Year <= input$yearRange[2])
  })
  
  # Plot: Demand Trend
  output$plotDemand <- renderPlot({
    data_filt() %>%
      ggplot(aes(Year, AveragePrice)) +
      geom_line(color = "dodgerblue", size = 1.2) +
      geom_point(color = "navy") +
      labs(
        title = "Annual Average Closing Price",
        y = "Average Price ($)", x = "Year"
      ) +
      scale_y_continuous(labels = dollar_format()) +
      theme_minimal()
  })
  
  # Plot: Cost Volatility
  output$plotVolatility <- renderPlot({
    data_filt() %>%
      ggplot(aes(Year, Volatility)) +
      geom_area(fill = "tomato", alpha = 0.6) +
      geom_line(color = "firebrick", size = 1.2) +
      labs(
        title = "Annual Price Volatility (High - Low)",
        y = "Price Range ($)", x = "Year"
      ) +
      theme_minimal()
  })
  
  # Plot: Volume Proxy
  output$plotVolume <- renderPlot({
    data_filt() %>%
      ggplot(aes(Year, TotalVolume, fill = as.factor(Year))) +
      geom_col(show.legend = FALSE) +
      scale_fill_viridis_d() +
      labs(
        title = "Total Annual Trading Volume",
        y = "Volume (in millions)", x = "Year"
      ) +
      scale_y_continuous(labels = label_number(scale = 1e-6, suffix = "M")) +
      theme_minimal()
  })
  
  # Insights (Investor-Friendly)
  output$insightsText <- renderUI({
    stats <- data_filt() %>%
      summarise(
        start_year      = min(Year),
        end_year        = max(Year),
        start_price     = round(first(AveragePrice), 4),
        end_price       = round(last(AveragePrice), 4),
        price_change    = round((last(AveragePrice) / first(AveragePrice) - 1) * 100, 1),
        avg_vol         = round(mean(Volatility, na.rm = TRUE), 2),
        peak_vol_year   = Year[which.max(Volatility)],
        peak_vol        = round(max(Volatility, na.rm = TRUE), 2),
        avg_volume      = round(mean(TotalVolume, na.rm = TRUE), 0)
      )
    
    HTML(paste0(
      '<h4>📌 Proposed Data-Driven Business Solution</h4>',
      '<p>This dashboard presents a comprehensive analysis of Hooters\' market performance from 2003 to 2025, using historical stock data as a proxy for investor sentiment and company health. Based on this data, we propose a multidimensional business revitalization plan targeting key challenges: declining valuation, operational volatility, and reduced investor engagement.</p>',
      
      '<h4>💡 Insight Summary (From Data)</h4>',
      '<ul>',
      sprintf('<li><b>Significant Price Shift:</b> Between %s and %s, the average price moved from $%s to $%s (%+s%%), indicating a %s%% %s. <i>Next Steps:</i> Announce new strategic initiatives, such as menu innovations and digital loyalty enhancements to restore value and investor confidence.</li>',
              stats$start_year, stats$end_year, stats$start_price, stats$end_price,
              stats$price_change, abs(stats$price_change),
              ifelse(stats$price_change < 0, "decline", "appreciation")),
      sprintf('<li><b>Margin Volatility Alert:</b> Average intraday high-low range stands at $%s, peaking at $%s in %s. <i>Next Steps:</i> Secure fixed-rate supply contracts and explore hedging options to stabilize margins.</li>',
              stats$avg_vol, stats$peak_vol, stats$peak_vol_year),
      sprintf('<li><b>Reduced Trading Activity:</b> Average annual volume of %s units indicates lower market engagement. <i>Next Steps:</i> Improve transparency with KPIs (Key Performance Indicators) and investor outreach to increase trading interest.</li>',
              format(stats$avg_volume, big.mark = ",")),
      '</ul>',
      '<h4>🧭 Strategic Proposal</h4>
      <ol>
      <li><b>Refresh the Menu:</b> Introduce quarterly limited-time specials to keep offerings fresh and help reignite customer/investor interest.</li>
      <li><b>Lock In Costs:</b> Secure fixed-price contracts for high-impact ingredients such as chicken, oil, and explore commodity hedging to stabilize cost structures and improve profit predictability.</li>
      <li><b>Boost Visibility:</b> Launch digital loyalty programs like app-based rewards and promote them via social media to create anew revenue channels.</li>
      <li><b>Engage Investors:</b> Host regular earnings Q&As and share simplified monthly KPIs (e.g., store growth, loyalty signups, same-store sales) to increase transparency and rebuild trust in leadership.</li>
      <li><b>Trim Underperformers:</b> Use internal benchmarks and close the bottom 10% of locations, reallocating capital to higher-performing assets and supporting long-term profitability.</li>
      </ol>'
    ))
  })
}

# 5. Launch App
shinyApp(ui = ui, server = server)
