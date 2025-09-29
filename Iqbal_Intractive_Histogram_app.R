####################################
# Md Iqbal Hossain
# PhD Candidate, 
# Computational and Applied Mathematics with a Concentration in Statistics at Old Dominion University#
# https://github.com/iqbal1012?tab=repositories  #
####################################


library(shiny)
data(airquality)

# Define UI for app that draws a histogram 
ui <- fluidPage(
  
  # App title ----
  titlePanel("Ozone Level and Temp"),
  
  # Sidebar layout with input and output definitions ----
  sidebarLayout(
    
    # Sidebar panel for inputs ----
    sidebarPanel(
      
      # Input: Slider for the number of bins ----
      sliderInput(inputId = "bins",
                  label = "Number of bins for Ozone:",
                  min = 1,
                  max = 50,
                  value = 25,
                  step = 2)
      
    ),
    
    # Main panel for displaying outputs ----
    mainPanel(
      
      # Output: Histogram ----
      plotOutput(outputId = "distPlot")
      
    )
  ),
  
  # 2nd sidebar layout
  sidebarLayout(
    
    # Sidebar panel for inputs ----
    sidebarPanel(
      
      # Input: Slider for the number of bins ----
      sliderInput(inputId = "bins",
                  label = "Number of bins for Temp:",
                  min = 1,
                  max = 40,
                  value = 20,
                  step = 1)
      
    ),
    
    # Main panel for displaying outputs ----
    mainPanel(
      
      # Output: Histogram ----
      plotOutput(outputId = "distPlot2")
      
    )
  )
)

# Define server logic required to draw a histogram ----
server <- function(input, output) {
  

  output$distPlot <- renderPlot({
    
    x    <- airquality$Ozone
    x    <- na.omit(x)
    bins <- seq(min(x), max(x), length.out = input$bins + 1)
    
    hist(x, breaks = bins, col = "purple", border = "black",
         xlab = "Ozone level",
         main = "Histogram of Ozone level")
    
  })
  
  # for 2nd sidebar layout
  output$distPlot2 <- renderPlot({
    
    y    <- airquality$Temp
    y    <- na.omit(y)
    bins <- seq(min(y), max(y), length.out = input$bins + 1)
    
    hist(y, breaks = bins, col = "red", border = "black",
         xlab = "Temp",
         main = "Histogram of Temp")
    
  })
  
}

# Create Shiny app ----
shinyApp(ui = ui, server = server)
