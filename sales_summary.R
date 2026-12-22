# AI Assistance Declaration: I used ChatGPT for ideas on README sections,
# a first draft of the README and tips on R Markdown formatting. I wrote
# this script myself. ChatGPT only saw a description of it in Prompt 7.
# Prompts used: all nine prompts are pasted at the top of README.md and
# in AI_Appendix.md. I verified outputs by running this
# script, knitting sales_summary.Rmd and checking the region totals again
# in base R. All final calculations are done by myself.
#
# sales_summary.R
# Antonio Yankov, BDA400
# Reads the made up sales file, cleans the region names and builds
# a summary by region and by month. Saves two tables and one chart.

library(dplyr)
library(ggplot2)

# 1. Read the data
sales <- read.csv("data/sales_synthetic.csv", stringsAsFactors = FALSE)

# 2. Clean it up
# The region column has extra spaces and mixed case ("north", " west")
# so I trim it and make every name Title Case.
sales <- sales %>%
  mutate(
    region  = tools::toTitleCase(tolower(trimws(region))),
    date    = as.Date(date),
    month   = format(date, "%Y-%m"),
    revenue = units * unit_price
  )

# 3. Summary by region
region_summary <- sales %>%
  group_by(region) %>%
  summarise(
    orders              = n(),
    units_sold          = sum(units),
    average_order_value = round(sum(revenue) / n(), 2),
    total_revenue       = round(sum(revenue), 2)
  ) %>%
  arrange(desc(total_revenue))

# 4. Summary by month
monthly_summary <- sales %>%
  group_by(month) %>%
  summarise(
    orders        = n(),
    units_sold    = sum(units),
    total_revenue = round(sum(revenue), 2)
  ) %>%
  arrange(month)

# 5. Save the results
dir.create("output", showWarnings = FALSE)
write.csv(region_summary, "output/region_summary.csv", row.names = FALSE)
write.csv(monthly_summary, "output/monthly_summary.csv", row.names = FALSE)

revenue_plot <- ggplot(region_summary, aes(x = reorder(region, -total_revenue), y = total_revenue)) +
  geom_col(fill = "steelblue") +
  labs(title = "Revenue by Region", x = "Region", y = "Revenue ($)") +
  theme_minimal()

ggsave("output/revenue_by_region.png", revenue_plot, width = 6, height = 4)

print(region_summary)
print(monthly_summary)
