library(shiny)
library(ggplot2)
library(dplyr)
library(DT)

# Load data
chick_weight <- read.csv("data/chick_weight.csv", stringsAsFactors = TRUE)
chick_weight$Diet <- factor(chick_weight$Diet)

# Serve static files from images folder
addResourcePath("images", "images")

ui <- fluidPage(
  titlePanel("Chick Weight Dashboard"),
  sidebarLayout(
    sidebarPanel(
      img(src = "images/chicken_image.png", alt = "Chick Weight Dashboard", width = "100%", style = "margin-bottom: 1em;"),
      h4("Filters"),
      checkboxGroupInput(
        "diet",
        "Select Diet(s):",
        choices = levels(chick_weight$Diet),
        selected = levels(chick_weight$Diet)
      ),
      sliderInput(
        "time_range",
        "Time Range (days):",
        min = 0,
        max = 21,
        value = c(0, 21),
        step = 1
      )
    ),
    mainPanel(
      fluidRow(
        column(4,
          wellPanel(
            h4("Mean Weight (g)"),
            textOutput("mean_weight")
          )
        ),
        column(4,
          wellPanel(
            h4("Number of Chicks"),
            textOutput("n_chicks")
          )
        ),
        column(4,
          wellPanel(
            h4("Max Weight (g)"),
            textOutput("max_weight")
          )
        )
      ),
      plotOutput("growth_plot", height = "400px"),
      h4("Filtered Data"),
      DTOutput("data_table")
    )
  )
)

server <- function(input, output, session) {
  filtered_data <- reactive({
    chick_weight %>%
      filter(Diet %in% input$diet,
             Time >= input$time_range[1],
             Time <= input$time_range[2])
  })

  output$mean_weight <- renderText({
    df <- filtered_data()
    if (nrow(df) == 0) return("—") else round(mean(df$weight), 1)
  })

  output$n_chicks <- renderText({
    df <- filtered_data()
    if (nrow(df) == 0) return(0) else n_distinct(df$Chick)
  })

  output$max_weight <- renderText({
    df <- filtered_data()
    if (nrow(df) == 0) return("—") else max(df$weight)
  })

  output$growth_plot <- renderPlot({
    df <- filtered_data()
    if (nrow(df) == 0) {
      return(plot.new())
    }
    ggplot(df, aes(x = Time, y = weight, color = Diet, group = Chick)) +
      geom_line(alpha = 0.5, linewidth = 0.5) +
      geom_point(alpha = 0.6, size = 1) +
      labs(
        title = "Chick Weight vs Time",
        x = "Time (days)",
        y = "Weight (g)"
      ) +
      theme_minimal()
  })

  output$data_table <- renderDT({
    filtered_data() %>%
      datatable(
        options = list(
          pageLength = 10,
          lengthMenu = c(5, 10, 25, 50, 100),
          scrollX = TRUE
        ),
        rownames = FALSE,
        filter = "top",
        class = "display compact stripe"
      )
  })
}

shinyApp(ui = ui, server = server)
