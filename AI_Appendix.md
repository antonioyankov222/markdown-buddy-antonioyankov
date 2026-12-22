# AI Appendix

> **AI Assistance Declaration:** I used ChatGPT for ideas on README sections, a first draft of the README and tips on R Markdown formatting. Prompts used: all nine are listed below. I verified outputs using the GitHub Markdown guide, the dplyr README on GitHub, running `sales_summary.R` myself, knitting `sales_summary.Rmd` in RStudio and checking the region totals again in base R. All final calculations are done by myself.

**Tool:** ChatGPT (GPT-6.2 Thinking)

**Date:** December 22, 2026

All nine prompts were in one chat. Below is each prompt, the key part of the answer and what I did with it.

## Step 1. README structure

### Prompt 1 (seed)

> Explain what sections a good GitHub README for an R data analysis project should include.

**Key response:** ChatGPT gave a table of 13 sections. Project Title, Project Overview, Objectives, Dataset Description, Tools & Technologies, Methodology, Key Findings, Data Visualizations, Recommendations, Repository Structure, Reproduction Instructions, Limitations, and Author & References. It also said "Not every project requires all 13 sections. For smaller projects, some sections can be combined."

### Prompt 2 (refinement)

> Revise the sections list so it's concise and uses Markdown headers and bullet formatting.

**Key response:** It cut the list to 12 numbered `##` headers with two or three bullets under each one.

### Prompt 3 (critique)

> Check the Markdown syntax for correctness and readability.

**Key response:** It said the syntax was valid. For readability it said to add one `#` title, drop the numbers from the headers, keep the capitals the same and leave a blank line between headers and bullets. It gave a cleaned up version.

### My outline after Step 1

This is the plain outline I planned for my README.

```markdown
# Project Title

## Overview
- What the project does and why

## Dataset
- Where the data comes from, size, columns

## Packages
- R version and packages

## How It Works
- The steps the script does

## Installation
- How to get R and the packages

## How to Run
- Commands to run the script and knit the report

## Example Code
- A short piece of the main code

## Outputs
- Files the script makes

## Repository Structure
- File tree

## Limitations
- What the project can't tell you

## License

## Author
```

### Verification check. Comparing with a real tidyverse README

I opened the dplyr README on GitHub (tidyverse/dplyr). Its sections are Overview, Backends, Installation (with a Development version part), Cheat Sheet, Usage, Getting help and Code of conduct. It also has a logo and badges at the top.

- Same as ChatGPT: both start with an Overview and both have Installation and code examples (dplyr calls it Usage).
- Different: dplyr is a package, so it's mostly about how to install it and use it. It has no Dataset, Methodology or Findings parts. ChatGPT's list fits an analysis project better.
- dplyr uses ` ``` r ` code blocks with the output under each line as `#>` comments. That's a nice way to show results.
- dplyr has a Getting help section. ChatGPT didn't suggest that. For a small school project I didn't need it.

I kept Overview, Installation and Example Code like dplyr, and kept Dataset and Outputs from ChatGPT's list because my project is an analysis. I left out Limitations and Author in the end to keep it short.

## Step 2. README draft

### Prompt 4 (seed)

> Here's a summary of my R project: It's a small R project called Sales Summary. It reads a made up sales file (data/sales_synthetic.csv) with 120 orders from January to June 2025. The columns are order_id, date, region, product, units and unit_price. The main script is sales_summary.R. It cleans the region names because some have extra spaces or different capitals, works out revenue as units times unit price, and then makes a summary by region (orders, units sold, average order and total revenue) and a summary by month. It saves output/region_summary.csv, output/monthly_summary.csv and a bar chart called output/revenue_by_region.png. There's also sales_summary.Rmd that explains the script and runs it as a report. It uses R 4.x with dplyr and ggplot2, and rmarkdown to knit the report. The data is synthetic so there's no real customer info in it. Generate a professional README.md file using Markdown.

**Key response:** It wrote a README.md file with Project Overview, Objectives, Dataset (with a column table), Tools and Technologies, Methodology, Outputs (with the chart embedded), Repository Structure, How to Run the Project and Limitations. It left out Key Findings and Author because I didn't give it that info. It also said "The execution instructions are based on your project description and have not been tested against the actual R scripts."

### Prompt 5 (refinement)

> Add sections for Installation, Example Code, and License. Keep tone concise and professional.

**Key response:** It added an Installation section, an Example Code block and a License section. The example cleaned the regions with `tolower(trimws(region))`. The license part said "No license has been specified for this project."

### Prompt 6 (critique)

> Review the Markdown for syntax errors and suggest 2 improvements for clarity.

**Key response:** It said there were no syntax errors. Its two tips were to say how average order value is worked out (total revenue divided by order count) and to say the commands should be run in the R console from the project folder.

### What I changed

- The example code used only `tolower()`, so it would print `north` but my script prints `North`. I changed it to `tools::toTitleCase(tolower(trimws(region)))` like my real script.
- I picked the MIT License and added a LICENSE file.
- I used both clarity tips.
- I removed `dir.create("output")` from How to Run because my script already does it.
- I added my knitted report and the AI disclosure.
- I rewrote the text in my own words and made it shorter.
- I checked the README in the Markdown preview in RStudio. The headers, tables, code blocks, file tree and image all show up right.

## Step 3. R Markdown file

### Prompt 7 (seed)

> Here's my R script description. Suggest Markdown formatting and code block examples.
>
> Script: sales_summary.R
> What it does: it reads data/sales_synthetic.csv (120 made up orders, Jan to Jun 2025), trims and fixes the region names, adds a month column and a revenue column (units * unit_price), then builds a summary by region and a summary by month with dplyr. It saves output/region_summary.csv, output/monthly_summary.csv and a ggplot bar chart output/revenue_by_region.png, and prints both tables.
> Inputs: data/sales_synthetic.csv with order_id, date, region, product, units, unit_price.
> Outputs: the two summary CSV files and the PNG chart.
> Packages: dplyr, ggplot2.
> I want to write an .Rmd file that explains this script and runs the code in chunks.

**Key response:** A table of Markdown elements (headers, bold, inline code, lists, code chunks, tables) and a full `.Rmd` template with a YAML header and named chunks like `{r setup}`, `{r import-data}`, `{r clean-data}`, `{r regional-summary}`, `{r monthly-summary}`, `{r revenue-chart}` and `{r export-results}`. It used `knitr::kable()` for the tables. It also listed chunk options like `echo=FALSE`, `message=FALSE` and `fig.width`.

### Prompt 8 (refinement)

> Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs).

**Key response:** It changed the YAML to `html_document` with `toc: true` and `highlight: tango`. It put Inputs, Outputs and Dependencies under `# Purpose` and put the numbered steps under `# Analysis`.

### Prompt 9 (critique)

> Is the Markdown consistent with RMarkdown best practices?

**Key response:** It said it was "largely consistent" but there was a chunk problem. It said to remove `id` attributes after the chunk headers, like `` ```{r setup, message=FALSE} id="yzqnt9" ``. It also said to set global options with `knitr::opts_chunk$set()` in the setup chunk and to keep the `.Rmd` and `.R` file the same.

### What I changed

- I checked my file for the `id="..."` thing and it wasn't there. It must have come from how the chat shows code, not from my file. So that "error" wasn't real.
- I used the global `knitr::opts_chunk$set()` setup chunk.
- ChatGPT's template used `n_distinct(order_id)` and different column names from my script. I made the `.Rmd` and `sales_summary.R` use the same names so they match.
- I added `table(sales$region)` before and after cleaning so you can see the cleaning work.
- I added a line with inline R code that names the top region, so the number comes from the data and not from me typing it.
- I knit it in RStudio. The table of contents, headers, highlighted code, tables and chart all showed up.

## My own check of the numbers

The course rules say to check the numbers a second way and not just trust one calculation. My R script is the main calculation. Then I worked out the region totals again in base R without dplyr. I cleaned the regions a different way too, with `gsub()` and `toupper()`.

```r
s   <- read.csv("data/sales_synthetic.csv")
reg <- toupper(gsub(" ", "", s$region))
rev <- s$units * s$unit_price
round(tapply(rev, reg, sum), 2)
table(reg)
```

| Region | Orders | Revenue in my script | Revenue in base R |
|---|---|---|---|
| East | 33 | 8800.51 | 8800.51 |
| South | 31 | 8005.41 | 8005.41 |
| North | 26 | 7656.55 | 7656.55 |
| West | 30 | 7034.67 | 7034.67 |

Everything matched. The total is 31,497.14 from 120 orders. I also checked that all 120 order IDs are different, so counting rows with `n()` is the same as counting orders.

Then I did a spot check by hand on two North orders. Order 1005 is 20 notebooks at 4.50, so 90.00. Order 1011 is 16 headphones at 59.00, so 944.00. Both match the revenue column.
