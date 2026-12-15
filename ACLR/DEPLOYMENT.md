# Distribution and GitHub submission

This guide follows Intro_Git_Github.pdf: page 2 describes sharing the application directory for runApp(), page 7 requests code and README documentation, page 38 illustrates commits and pushing, and page 41 permits browser uploads. The lecture places Shiny server administration beyond the course scope.

## Run locally

Set the working directory to the folder containing ui.R and server.R:

```r
source("install_packages.R") # first use only
library(shiny)
runApp()
```

## Create a repository and upload

Register at https://github.com/ and create a repository named aclr-stance-explorer. Use private access unless the research authorization permits public distribution. This project already contains README.md.

Option A, Git commands from the project directory:

```bash
git init
git add .
git commit -m "First commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/aclr-stance-explorer.git
git push -u origin main
```

Replace the URL with your actual repository. add stages files, commit saves the snapshot, remote connects to GitHub, and push sends the commits. The lecture example uses master; this sequence explicitly names and pushes main. Keep account tokens outside the project.

For later changes:

```bash
git add .
git commit -m "Update capstone project"
git push
```

Option B, also shown in the lecture: choose Add file > Upload files (or uploading an existing file for an empty repository), drag the extracted files and folders into GitHub, and commit the upload. Do not upload only the ZIP. The repository root should show ui.R, server.R, data/, and README.md. Give the instructor access to a private repository.

## Product distribution

An R user can download the full directory and run runApp(), as described in the lecture. A repository URL alone is different from a hosted Shiny application.

For a directly usable web-product link, register at https://www.shinyapps.io/. In RStudio choose Tools > Global Options > Publishing > Connect. Configure the account, then run:

```r
source("deploy.R")
```

The script uploads ui.R, server.R, and data/balance.csv. Verify research-data access permission and hosting access controls first. If public hosting is unsuitable, discuss the downloadable-directory option with the instructor. Do not claim a hosted product exists before deployment succeeds.

Official hosting guide: https://docs.posit.co/shinyapps.io/guide/getting_started/

## PowerPoint links

Insert the actual GitHub repository URL and hosted application URL on slide 16. Add clickable hyperlinks in PowerPoint, or run:

```bash
python3 update_ppt_links.py --repo https://github.com/YOUR_USERNAME/YOUR_REPOSITORY --app https://YOUR_ACCOUNT.shinyapps.io/YOUR_APP/
```

The updater changes presentation/ACLR_Capstone_Course.pptx and presentation/links.json. Verify both links and upload the updated PPT. Accounts and actual URLs remain pending. No video is required.
