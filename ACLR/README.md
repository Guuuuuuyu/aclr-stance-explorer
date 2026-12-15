# ACLR Single-Leg Stance Explorer



## Run the project

Extract the entire folder. Open ui.R in RStudio. Select Session > Set Working Directory > To Source File Location, then run:

```r
source("install_packages.R") # first use only
library(shiny)
runApp()
```

Keep ui.R, server.R, and data/ together. This version has no app.R. The optional descriptive analysis runs with `source("analysis.R")`.

## Lecture-based structure

| Lecture concept | Project implementation |
|---|---|
| ui.R / shinyUI() | Page layout, text, inputs, and output placeholders |
| server.R / shinyServer() | Data filtering, summaries, and plots |
| selectInput() | Choose outcome, vision, stage, and limb |
| plotOutput() / renderPlot() | Place and generate each figure |
| tableOutput() / renderTable() | Place and generate tables |
| input$... / output$... | Connect input and output IDs |
| runApp() | Run the two-file application directory |



## Data and purpose

 It uses stance duration, COP area, x/y range, and x/y SD. There are 84 condition combinations per outcome and 504 numerical values. The independent participant count remains seven.

V1 is preoperative, V5 is 24 weeks postoperative, and V6 is RTS clearance. Units are seconds, cm², and cm. Original x/y labels are retained. Directional velocities remain in the workbook but are excluded from the application pending coordinate/sign verification. COP algorithms, trial aggregation, and common analysis windows remain unverified.

Trajectories shows individual lines and group means. Limb comparison connects both limbs at the selected stage. Summary presents mean, sample SD, median, and n. Heatmap compares all six standardized outcomes for one stage/limb/vision condition. Data shows and downloads selected observations. About explains the question, source, and literature.

The stage selector affects Limb comparison and Heatmap. The limb selector affects Heatmap only. Outcome selection does not restrict Heatmap because it always compares all six outcomes. Constant heatmap columns receive zero, without a clinical interpretation.

## Findings and limitations

Forty-one of 42 eyes-open stance-duration observations equal 30.001 s. Injured-limb eyes-closed means are 11.05, 18.29, and 17.53 s. Five participants increase and two decrease from V1 to V6. Means and medians differ when COP-area distributions contain relatively large values.

The product is descriptive. There is no healthy control group, significance testing, causal claim, or RTS decision. R-side rendering checks cover outcomes and conditions; full browser end-to-end testing is not claimed.

## Submission

Included: UI/server code, analysis.R, clean CSV, reference workbook, report, 17-slide PPT, speaker notes, and a Chinese course guide. See DEPLOYMENT.md for Git commands and the lecture's browser-upload alternative. Actual GitHub and application URLs remain pending account creation and deployment. Add both URLs to slide 16 afterward.

Use appropriate research-data access controls. deploy.R uploads ui.R, server.R, and the CSV, not the workbook or original-ID mapping. README.md serves as repository documentation displayed on GitHub. Research references are in PROJECT_REPORT.md and the presentation.
