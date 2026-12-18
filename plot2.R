NEI <- readRDS("summarySCC_PM25.rds")
baltimore <- subset(NEI, fips == "24510")
balt_totals <- tapply(baltimore$Emissions, baltimore$year, sum, na.rm = TRUE)

png("plot2.png")
barplot(
  balt_totals,
  names.arg = names(balt_totals),
  xlab = "Year",
  ylab = "Total PM2.5 Emissions (Tons)",
  main = "Baltimore City PM2.5 Emissions (1999–2008)"
)
dev.off()
