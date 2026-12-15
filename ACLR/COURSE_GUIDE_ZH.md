# 与课程讲义对应的代码说明

本版按照 Introduction_to_shiny.pdf 第11页拆成 ui.R 与 server.R，没有 app.R，请不要混用旧版文件。

| 讲义页码与内容 | 本项目对应 |
|---|---|
| 第11–12页：UI、server、runApp | 两个主文件及目录运行方式 |
| 第14页：h3、p、a | About 页的标题、段落和参考文献链接 |
| 第16页：selectInput | 指标、视觉、阶段和肢体选择 |
| 第17–19页：输出位置与生成函数配对 | plotOutput 对应 renderPlot，tableOutput 对应 renderTable |
| 第27–30页：UI/server 示例 | shinyUI 与 shinyServer |
| 第35页：分页、下载 | tabsetPanel、tabPanel 和 CSV 下载 |

先看 ui.R，找到每个 input 与 output 的名字，再到 server.R 找对应计算。analysis.R 是普通分析，主要使用 read.csv、subset、aggregate、merge、scale 与 ggplot2。server.R 将类似代码放进 renderPlot 或 renderTable，使输入改变时自动更新。一个 reactive 筛选块用于减少重复代码。

Git/GitHub 部分按 Intro_Git_Github.pdf 第7、38、41页准备：代码和README、add/commit/push，以及网页拖拽上传。命令先add再commit，分支统一使用main。

讲义第2页允许直接分享目录给别人runApp，并说明服务器管理超出课程范围。上传GitHub不等于已有在线Shiny网址，因此另附可选托管步骤，方便最终PPT填入真实产品链接。

第一次打开 ui.R，将工作目录设为该文件所在文件夹，运行 source("install_packages.R")，再运行 library(shiny) 和 runApp()。
