if (!requireNamespace("rsconnect", quietly = TRUE)) install.packages("rsconnect")
# Connect your shinyapps.io account in RStudio first.
rsconnect::deployApp(appDir = ".", appName = "aclr-stance-explorer",
                    appFiles = c("ui.R", "server.R", "data/balance.csv"))
