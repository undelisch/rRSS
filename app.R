library(shiny)

# You shall be a small window! 
options(shiny.maxRequestSize=30*1024^2)

# UI goes here, cause that's how we do it
ui <- fluidPage(

  titlePanel("rSS"),
  
  # Sidebar with input fields, sliders & friends 
  sidebarLayout(
    sidebarPanel(
      h3("New Episode"),
      textInput("title", 
                "Title", width = '300px',
                placeholder = ""),
      textAreaInput(
        "description",
        "Description",
        value = "",
        width = '300px',
        rows = 5
      ),
      dateInput("pubdate",
                "Publishing Date", format = "D, d M yyyy"), # Format of date picker
      sliderInput("pubtime", "Publishing Time",
                  min = 0, max = 23, step = 1, value = 10, round = T),
      textInput("liveURL",
                "mp3 file URL",value = "https://"),
      fileInput("localfile",
                "Open local mp3 file"),
      textInput("duration", "Duration (h:mm:ss or m(m):ss)")
    ),
    
    # show the final XML code snipped in main panel (right)
    mainPanel(
      h3("XML Snippet"),
      verbatimTextOutput("vsnippet"),
      actionButton("copy", "Copy XML")
    )
  ),
  
  # Quick & dirty Javascript to copy the xml snippet content to the clipboard
  
  tags$script("
  $(document).on('click', '#copy', function() {
    var text = $('#vsnippet').text();
    var textarea = document.createElement('textarea');
    textarea.value = text;
    document.body.appendChild(textarea);
    textarea.select();
    document.execCommand('copy');
    textarea.remove();
  });
  ")
)

# define server logic to generate output
server <- function(input, output, session) {
  
  # date & time format processing 
  ## read in date as POSIXct and concatenate with time, then format for podcast XML item
  ## we need this exact format for proper podcast xml, don't ask me why 
  
  pubdate <- reactive({
    pub_datetime <- as.POSIXct(
      paste(input$pubdate, input$pubtime),
      format = "%Y-%m-%d %H"
    )
    
    format(pub_datetime, "%a, %d %b %Y %H:%M:%S %Z")
  })
  
  # output xml for the podcast feed 
  
  xmlsnippet <- reactive({
    fsize <- input$localfile$size
    duration <- "12:20"
    slug <- "mypod123"
    paste0("<item>\n",
           "\t<title>", input$title, "</title>","\n\t",
           "<description>", input$description, "</description>","\n\t",
           "<pubDate>", pubdate() ,"</pubDate>","\n\t",
           '<enclosure \n\t\t url="', input$liveURL, 
           '" \n\t\t type="audio/mpeg" \n\t\t length="', fsize, '" />',"\n\t",
           '<itunes:duration>',input$duration,'</itunes:duration>',"\n\t",
           '<guid isPermaLink="false">', slug, '</guid>', "\n",
           "</item>")
  })
  
  output$vsnippet <- renderText({
    xmlsnippet()
  })
  
  observeEvent(input$copy, {
    session$sendCustomMessage(
      "copyToClipboard",
      xmlsnippet()
    )
  })
}

# Run that shit! 
shinyApp(ui = ui, server = server)