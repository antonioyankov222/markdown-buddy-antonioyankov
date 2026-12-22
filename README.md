# Sales Summary

> **AI Assistance Declaration:** I used ChatGPT for ideas on README sections, a first draft of this README and tips on R Markdown formatting. Prompts used:
>
> 1. "Explain what sections a good GitHub README for an R data analysis project should include."
> 2. "Revise the sections list so it's concise and uses Markdown headers and bullet formatting."
> 3. "Check the Markdown syntax for correctness and readability."
> 4. "Here's a summary of my R project: [my summary]. Generate a professional README.md file using Markdown."
> 5. "Add sections for Installation, Example Code, and License. Keep tone concise and professional."
> 6. "Review the Markdown for syntax errors and suggest 2 improvements for clarity."
> 7. "Here's my R script description. Suggest Markdown formatting and code block examples." [my script description]
> 8. "Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs)."
> 9. "Is the Markdown consistent with RMarkdown best practices?"
>
> I verified outputs using the GitHub Markdown guide, the dplyr README on GitHub, running `sales_summary.R` myself, knitting `sales_summary.Rmd` in RStudio and checking the region totals again in base R. All final calculations are done by myself.

A small R project that cleans a made up sales file and sums up the sales by region and by month.
I'm Antonio Yankov and I made it for BDA400 to practice writing clear docs for an R project.

## Overview

The script reads 120 fake orders from January to June 2025.
Some region names are messy, like `" west"` or `NORTH`, so the script cleans them first.
Then it works out the revenue for each order and builds two summary tables and one bar chart.

## Dataset

The data is in [`data/sales_synthetic.csv`](data/sales_synthetic.csv).
It is synthetic, so there is no real customer info in it.

| Column | Description |
| --- | --- |
| `order_id` | Order number |
| `date` | Order date (YYYY-MM-DD) |
| `region` | Sales region |
| `product` | Product name |
| `units` | Units sold |
| `unit_price` | Price of one unit in dollars |

## Packages

- R 4.x
- `dplyr` for cleaning and summaries
- `ggplot2` for the chart
- `rmarkdown` and `knitr` to knit the report

## How It Works

1. Read `data/sales_synthetic.csv`.
2. Trim the spaces in the region names and make them Title Case.
3. Work out revenue for each order as `units * unit_price`.
4. Sum up each region. That means orders, units sold, average order value and total revenue. Average order value is total revenue divided by the number of orders.
5. Sum up each month. That's orders, units sold and total revenue. There's no average order value for the months.
6. Save the two tables as CSV files and save a bar chart of revenue by region.

## Installation

1. Install R 4.x. RStudio is optional but it makes knitting easier.
2. Clone or download this repo.
3. Install the packages.

```r
install.packages(c("dplyr", "ggplot2", "rmarkdown", "knitr"))
```

## How to Run

Run these in the R console from the project folder.

```r
source("sales_summary.R")
```

The script makes the `output/` folder by itself and saves the results there.

To build the report, open `sales_summary.Rmd` in RStudio and click **Knit**, or run this.

```r
rmarkdown::render("sales_summary.Rmd")
```

Knitting needs Pandoc. It comes with RStudio.

## Example Code

This is the main part of the script. It cleans the regions and builds the region summary.

```r
library(dplyr)

sales <- read.csv("data/sales_synthetic.csv")

region_summary <- sales %>%
  mutate(
    region  = tools::toTitleCase(tolower(trimws(region))),
    revenue = units * unit_price
  ) %>%
  group_by(region) %>%
  summarise(
    orders              = n(),
    units_sold          = sum(units),
    average_order_value = round(sum(revenue) / n(), 2),
    total_revenue       = round(sum(revenue), 2)
  ) %>%
  arrange(desc(total_revenue))

print(region_summary)
```

## Outputs

| File | Description |
| --- | --- |
| [`output/region_summary.csv`](output/region_summary.csv) | Orders, units, average order value and revenue per region |
| [`output/monthly_summary.csv`](output/monthly_summary.csv) | Orders, units and revenue per month |
| [`output/revenue_by_region.png`](output/revenue_by_region.png) | Bar chart of revenue by region |
| [`sales_summary.html`](sales_summary.html) | The knitted report |

![Bar chart of total revenue by region](output/revenue_by_region.png)

## Repository Structure

```text
markdown-buddy-antonioyankov/
├── README.md
├── LICENSE
├── sales_summary.R
├── sales_summary.Rmd
├── sales_summary.html
├── Reflection.md
├── AI_Appendix.md
├── data/
│   └── sales_synthetic.csv
└── output/
    ├── region_summary.csv
    ├── monthly_summary.csv
    └── revenue_by_region.png
```

## License

This project uses the MIT License. See [LICENSE](LICENSE).

## AI Assistance Disclosure

**Tool:** ChatGPT

**Prompts:** all nine are pasted in the declaration at the top. ChatGPT's answers are in [AI_Appendix.md](AI_Appendix.md).

**Changes I made after reviewing the outputs**

- ChatGPT's Example Code only used `tolower()` on the regions, so its output would say `north` and not `North` like my real script. I changed it to match `sales_summary.R`.
- ChatGPT left the license as "not specified". I picked MIT and added a LICENSE file.
- I took both of its clarity tips. The README now says what average order value means and says to run the commands from the project folder.
- I dropped the `dir.create("output")` line from How to Run because my script already makes the folder.
- I added the knitted report to the Outputs table and the file tree.
- I left out the Limitations section it suggested, since this is just a small practice project.
- I rewrote most of the sentences in my own words so it's shorter and easier to read.
