library(shiny)
library(digest)

ui <- fluidPage(
  titlePanel("Hash Generator"),
  sidebarLayout(
    sidebarPanel(
      textInput("input_text", "Input String", value = "Hello World"),
      selectInput("algo", "Hash Algorithm",
                   choices = c("md5", "sha1", "sha256", "sha512"))
    ),
    mainPanel(
      h3("Hash Result"),
      verbatimTextOutput("hash_result")
    )
  )
)

server <- function(input, output) {
  output$hash_result <- renderText({
    # digest(x, algo = "...", serialize = FALSE)
    # We use serialize = FALSE to ensure it hashes the string itself,
    # not the R object representation.
    digest(input$input_text, algo = input$algo, serialize = FALSE)
  })
}


shinyApp(ui, server)
