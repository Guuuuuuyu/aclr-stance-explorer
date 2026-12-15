# ACLR Single-Leg Stance Explorer

Yu Gu · Product Development Capstone

## Background and literature review

Single-leg stance provides a practical setting for describing postural-control performance. Stance duration describes how long a person maintains the task, while center-of-pressure (COP) measures characterize sway during testing. Considering these outcomes together may provide a more complete description than either alone.

Henriksson et al. (2001) compared 25 ACLR participants with 20 controls across stance and perturbation conditions. Most outcomes were similar, although some perturbation responses differed. Dingenen et al. (2015) compared 20 ACLR participants with 20 controls and observed greater eyes-closed COP displacement during a double-to-single-leg transition, without clear operated-versus-nonoperated limb differences. The transition task differs from the static stance task used here. These studies motivate attention to task and visual conditions rather than assuming that all balance measures describe the same construct.

This project develops an interactive product for inspecting longitudinal participant-level data. Its purpose is to make group summaries, individual patterns, and testing conditions available together.

## Product design

The intended users are the course instructor, classmates, and researchers. The app addresses three questions:

1. How do stance outcomes differ across preoperative testing, 24 weeks postoperative, and RTS clearance?
2. How do injured and uninjured limbs, and eyes-open and eyes-closed conditions, compare within participants?
3. What information do COP outcomes provide when stance duration is close to its upper limit?

The interface contains About, Trajectories, Limb comparison, Summary, Heatmap, and Data tabs. Filters update the relevant plots and tables. Users can inspect the figures and download the current outcome data. The separate analysis.R script calculates V6 minus V1 individual changes.

## Data source and preparation

This is a secondary analysis of existing research summaries in `Results_V1_V5_V6_S1-S7.xlsx`, supplied by Yu Gu. No new recruitment or data collection occurred for this product. The analysis includes S1, S2, S3, S4, S5, S6, and S7 because they have Visits 1, 5, and 6 with complete values for the selected outcomes and conditions. The provider confirmed V1 as preoperative, V5 as 24 weeks postoperative, and V6 as RTS clearance.

Each visit includes injured and uninjured limbs under eyes-open and eyes-closed conditions. Outcomes are stance duration (ST, s), COP area (cm²), x/y range (cm), and x/y standard deviation (cm). Seven participants yield 84 condition combinations and 504 outcome values. None of the included numerical values is missing. The independent participant count remains seven.

The source contains participant records, repeated preparation blocks, and summary rows. Preparation retains participant records, removes identical duplicate entries, excludes summary rows, and converts the data to long format: subject, visit, injured_side, limb, vision, metric, value, and unit. Full source precision is retained, including ST values of 30.001 s.

The original x/y coordinate labels are preserved. Anatomical directions and directional velocity sign/coordinate transformations remain unverified, so velocity outcomes are excluded. Raw COP time series, trial counts, aggregation methods, filtering, COP-area algorithms, and common analysis windows are unavailable or unverified. The product does not claim to reproduce signal processing.

## Analysis methods

For each outcome, stage, limb, and visual condition, the app calculates the mean, sample SD using n−1, median, minimum, and maximum. Longitudinal plots show individual lines with a selectable mean or median overlay. Paired plots connect conditions from the same participant. Change scores equal the comparison-stage value minus the baseline-stage value. A zero reference distinguishes increases from decreases without assigning clinical status.

The heatmap selects one stage, limb, and visual condition. Each participant contributes one row. Outcomes are standardized using scale(), with zero assigned to constant outcomes. Colors describe relative numerical values, not clinical status. No clustering or prediction model is included.

The project does not perform significance testing, estimate causal treatment effects, or build prediction models. Stages use a categorical axis because RTS-clearance timing can vary and the intervals should not appear equally spaced in elapsed time.

## Results and insights

### Eyes-open stance duration approaches an upper limit

Of 42 eyes-open observations, 41 equal 30.001 s and one equals 28.249 s. Injured-limb mean duration equals 30.001 s at all stages. This pattern suggests limited variation in eyes-open duration in this sample. COP outcomes still vary, providing another descriptive dimension. Unverified analysis windows prevent a claim of superior clinical sensitivity.

### Eyes-closed duration does not increase monotonically

| Limb | Preoperative, mean ± SD (s) | 24 weeks postoperative | RTS clearance |
|---|---:|---:|---:|
| Injured | 11.05 ± 7.20 | 18.29 ± 8.85 | 17.53 ± 10.57 |
| Uninjured | 14.57 ± 10.07 | 13.46 ± 5.78 | 17.43 ± 9.39 |

The injured-limb mean is higher at 24 weeks than preoperatively and slightly lower at RTS clearance than at 24 weeks. Similar limb means at RTS clearance do not establish symmetry in every individual or normal performance.

### Participants change in different directions

From V1 to V6, injured-limb eyes-closed duration increases in five participants and decreases in two. Changes range from approximately −13.10 to +23.44 s. S4 decreases from 20.88 to 7.78 s, whereas S6 increases from 3.80 to 27.24 s. Individual trajectories reveal patterns that group means alone conceal.

### COP-area summaries depend on the individual distribution

| Condition | Preoperative mean (cm²) | 24 weeks postoperative | RTS clearance |
|---|---:|---:|---:|
| Injured, eyes open | 12.68 | 10.97 | 11.96 |
| Uninjured, eyes open | 15.55 | 11.78 | 13.98 |
| Injured, eyes closed | 68.33 | 39.36 | 47.74 |
| Uninjured, eyes closed | 73.82 | 37.74 | 32.23 |

Injured-limb eyes-closed medians are 36.32, 36.19, and 35.52 cm². Their relatively stable pattern contrasts with means of 68.33, 39.36, and 47.74 cm². Relatively large participant values influence the means. The Summary tab presents means and medians together without deleting any values. Numerical changes are not automatically interpreted as clinical improvement, especially when stance duration and COP analysis windows may differ.

## Visualization principles

Blue identifies the injured limb and orange the uninjured limb, with additional shape cues in the app. Individual and paired relationships remain visible. Each outcome retains its own unit. Heatmaps standardize outcomes before comparison and explain that color indicates relative numerical values rather than clinical quality. Change plots show a zero reference. Stage axes avoid suggesting equal elapsed time. No significance symbols or unsupported clinical thresholds are added.

## Limitations

The sample is small and complete-case selection may introduce bias. There is no healthy control group, and the uninjured limb is not automatically a normal reference. The lack of raw signals and verified common analysis windows limits interpretation of COP differences. Trial aggregation and algorithms may also affect comparability. Observational stage differences cannot establish surgical or rehabilitation effects. RTS clearance is a recorded assessment stage, not a decision generated by this application.

## Deliverables and deployment status

The project includes the application, clean data, descriptive outputs, a straightforward analysis script, a PowerPoint presentation, speaker notes, and deployment instructions. Checks cover data completeness, all outcome choices, plot outputs, tables, and constant-column heatmap handling. The original environment prevented local port listening, so a full browser end-to-end check was not completed. GitHub and shinyapps.io accounts remain uncreated. Actual deployment and resource links must be completed using the supplied guide.

## References

Henriksson M, Ledin T, Good L. Postural control after anterior cruciate ligament reconstruction and functional rehabilitation. *Am J Sports Med*. 2001;29(3):359–366. https://doi.org/10.1177/03635465010290031801

Dingenen B, Janssens L, Claes S, Bellemans J, Staes FF. Postural stability deficits during the transition from double-leg stance to single-leg stance in anterior cruciate ligament reconstructed subjects. *Hum Mov Sci*. 2015;41:46–58. https://doi.org/10.1016/j.humov.2015.02.001

Posit. Shinyapps.io getting started. https://docs.posit.co/shinyapps.io/guide/getting_started/
