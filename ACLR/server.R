# Server: read data, filter selections, and generate outputs.
# Simple capstone app: Shiny + ggplot2 + base R
library(shiny)
library(ggplot2)

data <- read.csv("data/balance.csv")
data$visit <- factor(data$visit, levels = c("V1", "V5", "V6"),
                     labels = c("Preoperative", "24 weeks", "RTS clearance"))
data$limb <- factor(data$limb, levels = c("injured", "uninjured"),
                    labels = c("Injured", "Uninjured"))
data$vision <- factor(data$vision, levels = c("O", "C"),
                      labels = c("Eyes open", "Eyes closed"))
outcomes <- c("Stance duration" = "ST", "COP area" = "COParea",
              "COP x range" = "COPxRange", "COP y range" = "COPyRange",
              "COP x SD" = "COPxSD", "COP y SD" = "COPySD")
colors <- c("Injured" = "#0072B2", "Uninjured" = "#D55E00")
font <- if (Sys.info()[["sysname"]] == "Darwin") "Arial" else "sans"
theme_set(theme_minimal(base_size = 13, base_family = font))
# A portable PNG device avoids system-font problems on some Macs.
if (requireNamespace("ragg", quietly = TRUE)) {
  options(device = function(...) ragg::agg_png(tempfile(fileext = ".png"), ...))
}

server <- function(input, output, session) {
  # Re-run this simple subset whenever the outcome or vision choice changes.
  selected <- reactive({
    subset(data, metric == input$metric & vision == input$vision)
  })

  output$trajectory <- renderPlot({
    d <- selected()
    means <- aggregate(value ~ visit + limb, data = d, FUN = mean)
    ggplot(d, aes(visit, value, color = limb)) +
      geom_line(aes(group = interaction(subject, limb)), alpha = 0.25) +
      geom_point(aes(shape = limb), alpha = 0.55) +
      geom_line(data = means, aes(group = limb), linewidth = 1.2) +
      geom_point(data = means, size = 3) +
      scale_color_manual(values = colors) +
      labs(x = NULL, y = paste(input$metric, "(", unique(d$unit), ")"),
           color = "Limb", shape = "Limb")
  })

  output$paired <- renderPlot({
    d <- subset(selected(), visit == input$visit)
    ggplot(d, aes(limb, value, group = subject)) +
      geom_line(color = "grey65") +
      geom_point(aes(color = limb, shape = limb), size = 3) +
      scale_color_manual(values = colors) +
      labs(x = NULL, y = paste(input$metric, "(", unique(d$unit), ")"),
           title = input$visit, color = "Limb", shape = "Limb")
  })

  output$summary <- renderTable({
    d <- selected()
    means <- aggregate(value ~ visit + limb, d, mean)
    sds <- aggregate(value ~ visit + limb, d, sd)
    medians <- aggregate(value ~ visit + limb, d, median)
    result <- means
    names(result) <- c("Stage", "Limb", "Mean")
    result$SD <- sds$value
    result$Median <- medians$value
    result$n <- 7
    result
  }, digits = 2)

  output$heatmap <- renderPlot({
    d <- subset(data, visit == input$visit & limb == input$limb & vision == input$vision)
    wide <- reshape(d[, c("subject", "metric", "value")],
                    idvar = "subject", timevar = "metric", direction = "wide")
    wide <- wide[order(wide$subject), ]
    matrix <- as.matrix(wide[, -1])
    z <- scale(matrix)
    z[!is.finite(z)] <- 0
    plot_data <- data.frame(
      Subject = rep(wide$subject, times = ncol(z)),
      Outcome = rep(sub("value.", "", names(wide)[-1], fixed = TRUE), each = nrow(z)),
      Z = as.vector(z)
    )
    ggplot(plot_data, aes(Outcome, Subject, fill = Z)) +
      geom_tile(color = "white") +
      scale_fill_gradient2(low = "#2166AC", mid = "white", high = "#B2182B", midpoint = 0) +
      labs(title = paste(input$visit, input$limb, input$vision), fill = "z score")
  })

  output$table <- renderTable({
    selected()[, c("subject", "visit", "limb", "vision", "value", "unit")]
  }, digits = 3)

  output$download <- downloadHandler(
    filename = function() paste0(input$metric, "_data.csv"),
    content = function(file) write.csv(selected(), file, row.names = FALSE)
  )
}

shinyServer(server)
