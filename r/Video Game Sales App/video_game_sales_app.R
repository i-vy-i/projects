# this file uses a dataset to create an interactive graph as a Shiny App

# load data
games <- read.csv("games.csv", na.strings = "N/A")

# remove missing values
sum(is.na(games))

games_clean <- na.omit(games)
sum(is.na(games_clean))

# shiny app -> Global Video Game Sales by Year Filtered by Publisher
library(shiny)
library(plotly)
library(dplyr)

make_publisher_palette <- function(keys, seed = 123) {
  n <- length(keys)
  hues <- seq(0, 360, length.out = n + 1)[-1]
  set.seed(seed)
  hues <- sample(hues, n)
  cols <- grDevices::hcl(h = hues, c = 80, l = 55)
  names(cols) <- keys
  cols
}
publisher_levels <- sort(unique(games_clean$Publisher))
publisher_colors <- make_publisher_palette(publisher_levels)

ui <- fluidPage(
  titlePanel("Global Video Game Sales by Year Filtered by Publisher"),
  sidebarLayout(
    sidebarPanel(
      selectizeInput(
        "pubs", "Publishers",
        choices = publisher_levels,
        multiple = TRUE, 
        options = list(placeholder = "Type to search and filter…")
      ),
      sliderInput(
        "year", "Year",
        min = floor(min(games_clean$Year, na.rm = TRUE)),
        max = ceiling(max(games_clean$Year, na.rm = TRUE)),
        value = c(floor(min(games_clean$Year, na.rm = TRUE)),
                  ceiling(max(games_clean$Year, na.rm = TRUE))),
        step = 1
        ),
      sliderInput(
        "sales", "Global Sales (millions)",
        min = floor(min(games_clean$Global_Sales, na.rm = TRUE)),
        max = ceiling(max(games_clean$Global_Sales, na.rm = TRUE)),
        value = c(floor(min(games_clean$Global_Sales, na.rm = TRUE)),
                  ceiling(max(games_clean$Global_Sales, na.rm = TRUE)))
    ),
    checkboxInput("show_legend", "Show legend", value = FALSE)
  ),
  mainPanel(
    plotlyOutput("plot", height = 650)
    )
  )
)

server <- function(input, output, session) {
  filtered <- reactive({
    df <- games_clean %>%
      filter(
        Year >= input$year[1], Year <= input$year[2],
        Global_Sales >= input$sales[1], Global_Sales <= input$sales[2]
        )
    if (length(input$pubs)) df <- df %>% filter(Publisher %in% input$pubs)
    df
  })
  
  output$plot <- renderPlotly({
    df <- filtered()
    plot_ly(
      df, 
      x = ~Year, 
      y = ~Global_Sales,
      type = "scattergl", 
      mode = "markers",
      color = ~Publisher,
      colors = publisher_colors,
      marker = list(size = 10, opacity = 0.5),
      hoverinfo = "text",
      text = ~paste0(
        "<b>", Name, "</b>",
        "<br><i>", Publisher, "</i>",
        "<br>Year: ", Year,
        "<br>Global Sales: ", Global_Sales)
    ) %>%
      layout(
        xaxis = list(
          title = list(
            text = "Year", 
            font = list(size = 18, family = "Arial, bold")
            )
          ),
          yaxis = list(
            title = list(
              text = "Global Sales (millions)",
              font = list(size = 18, family = "Arial, bold")
            )
          ),
        legend = list(orientation = "h"),
        showlegend = isTRUE(input$show_legend)
      )
  })
}

shinyApp(ui, server)
