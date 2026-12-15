# Speaker notes (approximately 10–12 minutes)

## 1. ACLR Single-Leg Stance Explorer

This project presents a Shiny data product for seven participants with complete longitudinal observations. The application combines stance duration with COP outcomes across three follow-up stages. It supports descriptive exploration, not diagnosis or return-to-sport decisions.

## 2. Background and literature

Henriksson et al. (2001) evaluated 25 ACLR participants and 20 controls. Most outcomes were similar, although some perturbation responses differed. Dingenen et al. (2015) evaluated 20 ACLR participants and 20 controls and reported greater COP displacement with eyes closed during a double-to-single-leg transition. That transition task differs from this static stance project. Sources: https://doi.org/10.1177/03635465010290031801 and https://doi.org/10.1016/j.humov.2015.02.001

## 3. Product goals and intended users

The application asks how stance duration and COP outcomes describe the same participants over time. Users can compare stages, limbs, and vision conditions and download data. The lecture-style ui.R/server.R structure uses selectInput(), plotOutput(), renderPlot(), tableOutput(), and renderTable(). Base R handles the summaries.

## 4. Real-world data and repeated observations

This is a secondary analysis of an existing research dataset, with no new recruitment or measurement. The provider confirmed Visit 1 as preoperative, Visit 5 as 24 weeks postoperative, and Visit 6 as RTS clearance. Seven participants times three visits times two limbs times two visual conditions produces 84 condition combinations. Six outcomes yield 504 values, but the independent participant count remains seven.

## 5. Data preparation and quality checks

The workbook includes participant records, repeated preparation blocks, and summary rows. Cleaning retains participant-level records, removes identical duplicates, and checks complete visit and condition coverage for all six outcomes. Values of 30.001 s are preserved. Directional velocity fields have multiple coordinate/sign versions and are excluded pending verification. No raw COP signals were reprocessed.

## 6. Interactive Shiny application

Demonstrate the app by selecting stance duration and eyes closed, then comparing group means with individual trajectories. Select COP area and inspect its Summary table. Choose a stage for Limb comparison and a stage and limb for the Heatmap. The Download button exports the filtered outcome CSV. The standalone analysis.R script calculates individual V6 minus V1 changes.

## 7. Eyes-open stance duration approaches 30 s

The chart displays means. The injured limb equals 30.001 s at all stages. The uninjured limb averages 29.75 s preoperatively and 30.001 s at the later stages. Source precision is retained even when display rounding shows 30.00. These values suggest a ceiling pattern in this sample. Similar stance duration does not demonstrate identical postural control. Each mean represents seven participants.

## 8. Eyes-closed duration is not steadily increasing

The injured-limb mean rises from 11.05 s preoperatively to 18.29 s at 24 weeks, then is slightly lower at RTS clearance at 17.53 s. Uninjured-limb means are 14.57, 13.46, and 17.43 s. No significance testing is performed. The horizontal axis represents stage order rather than equal elapsed time. Each mean includes seven participants.

## 9. Individual trajectories differ

Each line follows one participant. S4 decreases from 20.88 to 7.78 s, whereas S6 increases from 3.80 to 27.24 s. Changes range from approximately -13.10 to +23.44 s. The group mean cannot represent every participant.

## 10. Eyes-open COP area provides another view

Mean injured-limb area is 12.68, 10.97, and 11.96 cm². Uninjured-limb means are 15.55, 11.78, and 13.98 cm². This illustrates a different measurement dimension, not proven superior clinical sensitivity. Analysis windows and COP algorithms still require verification.

## 11. Large individual values influence the mean

Mean COP area is 68.33, 39.36, and 47.74 cm², whereas the corresponding medians are 36.32, 36.19, and 35.52 cm². This contrast shows how relatively large individual values influence the group mean. The app retains these values and displays means and medians in the Summary tab. They are not removed or classified as errors without raw-data evidence.

## 12. Standardized outcome heatmap

Each outcome is standardized across the seven selected participants using the sample standard deviation. Positive z scores indicate values above the selected sample mean, not better performance. A basic scale() transformation produces the heatmap. Constant columns receive zero. Clustering is omitted to keep the code accessible.

## 13. Visualization principles

Blue and orange identify the two limbs, with marker shapes providing an additional cue in the application. Individual observations remain visible. Change plots include a zero reference. Heatmaps standardize outcomes so that measurement units do not dominate color. Follow-up stages use a categorical axis. No significance symbols or unvalidated clinical cutoffs are added.

## 14. Research and product limitations

Seven complete cases may introduce selection bias and limit generalizability. Repeated observations do not increase the independent participant count to 84 or 504. There is no healthy control group. COP algorithms and common analysis windows remain unverified, and unequal stance durations may affect comparability. Observed stage changes do not establish causality. RTS clearance is a recorded visit, not a decision made by this application.

## 15. Insights supported by the product

Eyes-open stance duration is close to its ceiling, while COP outcomes provide another descriptive view. Injured-limb eyes-closed duration has a higher mean at 24 weeks than preoperatively, but participants change in different directions. Comparing means with medians reveals the influence of large values. The value of the product is that users can inspect and challenge these patterns through interactive selections.

## 16. Project files and deployment links

The ui.R and server.R files, clean data, figures, report, and speaker notes are prepared. The structure follows Introduction_to_shiny.pdf, pages 11-19. GitHub instructions follow Intro_Git_Github.pdf, pages 7, 38, and 41. R-side checks passed, but this environment blocked a local web server, so browser end-to-end testing was not completed. GitHub and shinyapps.io accounts have not been created. Follow DEPLOYMENT.md, then update this slide with the actual repository and application URLs using the supplied script.

## 17. References and data source

The research references inform the background only. Their findings are not treated as results from this dataset. The data source is Results_V1_V5_V6_S1-S7.xlsx, supplied by Yu Gu. Full references and the official deployment guide are also included in the report.
