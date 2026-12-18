NEI <- readRDS("summarySCC_PM25.rds")
totals <- tapply(NEI$Emissions, NEI$year, sum, na.rm = TRUE)

png("plot1.png")
barplot(
  totals / 1e6,
  names.arg = names(totals),
  xlab = "Year",
  ylab = "PM2.5 Emissions (Million Tons)",
  main = "Total US PM2.5 Emissions (1999–2008)"
)
dev.off()
