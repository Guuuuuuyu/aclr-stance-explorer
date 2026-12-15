# User interface: layout and input/output controls.
library(shiny)
outcomes <- c("Stance duration" = "ST", "COP area" = "COParea",
              "COP x range" = "COPxRange", "COP y range" = "COPyRange",
              "COP x SD" = "COPxSD", "COP y SD" = "COPySD")
shinyUI(fluidPage(
  titlePanel("ACLR Single-Leg Stance Explorer"),
  sidebarLayout(
    sidebarPanel(
      selectInput("metric", "Outcome", outcomes),
      selectInput("vision", "Visual condition", c("Eyes open", "Eyes closed"),
                  selected = "Eyes closed"),
      selectInput("visit", "Stage for comparisons and heatmap",
                  c("Preoperative", "24 weeks", "RTS clearance"), selected = "RTS clearance"),
      selectInput("limb", "Limb for heatmap", c("Injured", "Uninjured")),
      downloadButton("download", "Download outcome data"),
      hr(),
      p("7 participants, complete V1/V5/V6 follow-up."),
      p("For descriptive research only. No diagnosis or RTS decisions.")
    ),
    mainPanel(
      tabsetPanel(
        tabPanel("About",
          h3("Research question"),
          p("How do stance duration and COP outcomes change across follow-up stages and testing conditions?"),
          h4("Data source"),
          p("Research data supplied by Yu Gu, filtered and renumbered in Results_V1_V5_V6_S1-S7.xlsx."),
          p("V1: preoperative; V5: 24 weeks postoperative; V6: return-to-sport clearance."),
          p("7 participants x 3 stages x 2 limbs x 2 visual conditions = 84 observations per outcome. Six outcomes contain 504 values."),
          h4("How to use"),
          p("Select an outcome and visual condition. Compare individual trajectories with group means, inspect paired limb values, and view a standardized heatmap."),
          h4("Interpretation"),
          p("Repeated observations are not independent participants. There is no healthy control group. COP algorithms and common analysis windows remain unverified. x/y labels retain the source coordinates. Directional velocities are excluded pending coordinate verification."),
          h4("Literature"),
          p("Henriksson et al. (2001) and Dingenen et al. (2015) motivate examining task and visual conditions. Dingenen used a transition task, which differs from static stance."),
          a("Henriksson et al. (2001)", href = "https://doi.org/10.1177/03635465010290031801"), br(),
          a("Dingenen et al. (2015)", href = "https://doi.org/10.1016/j.humov.2015.02.001")
        ),
        tabPanel("Trajectories", plotOutput("trajectory", height = 470),
          p("Thin lines: participants. Thick lines: means. Stages are ordered categories, not equal time intervals.")),
        tabPanel("Limb comparison", plotOutput("paired", height = 450),
          p("Each line connects the two limbs of one participant at the selected stage.")),
        tabPanel("Summary", tableOutput("summary"),
          p("Sample SD uses n - 1. These are descriptive statistics, without significance tests.")),
        tabPanel("Heatmap", plotOutput("heatmap", height = 450),
          p("All six outcomes at the selected stage, limb, and visual condition. Columns are standardized across seven participants. Constant columns receive zero. Color is not a clinical ranking.")),
        tabPanel("Data", tableOutput("table"))
      )
    )
  )
))
