# Reflection

> **AI Assistance Declaration:** I used ChatGPT for ideas on README sections, a first draft of the README and tips on R Markdown formatting. Prompts used: all nine are pasted at the top of [README.md](README.md) and in [AI_Appendix.md](AI_Appendix.md). I verified outputs using the GitHub Markdown guide, the dplyr README on GitHub, running `sales_summary.R` myself, knitting `sales_summary.Rmd` in RStudio and checking the region totals again in base R. All final calculations are done by myself.

Antonio Yankov, BDA400

## 1. How did AI help with your documentation, and where did it fall short?

It helped a lot with the starting part. I didn't really know what goes in a README besides a title and maybe how to install it. ChatGPT gave me like 13 sections right away. That was way more than I needed but it gave me something to pick from. The R Markdown template was useful too.

But it fell short on anything it couldn't see. It never saw my actual script. It only had my description, so its example code didn't match my code. It also wrote everything in a very formal way, so I rewrote most of it.

## 2. How did you check and improve what the AI gave you?

I didn't just copy it. I compared the README sections to the real dplyr README on GitHub. Then I went through the example code line by line next to my script. That's how I found that it used `tolower()` only, so the regions would come out as `north` and not `North`.

For the `.Rmd` I knit it in RStudio and checked that the tables and the chart showed up and that the numbers matched what `sales_summary.R` prints. But both files use the same code, so I also worked out the region totals again in base R and did two orders by hand. They all matched. I also checked the README in the Markdown preview.

## 3. What did you learn about using AI in an ethical way?

Mostly that I have to say when I used it and be honest about how much. That's why there's a declaration at the top of each file and a full list of prompts in the appendix. I also learned that I'm still the one who's responsible if something is wrong, even if the AI wrote it first.

I also only gave it fake data. The sales file is synthetic so there's no real customer info in the chat. In a real job I'd have to be careful about that too.
