library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

comb_idx <- grepl("comb", SCC$SCC.Level.One, ignore.case = TRUE)
coal_idx <- grepl("coal", SCC$EI.Sector, ignore.case = TRUE) |
  grepl("coal", SCC$SCC.Level.Four, ignore.case = TRUE)
coal_scc <- SCC$SCC[comb_idx & coal_idx]

coal_nei <- subset(NEI, SCC %in% coal_scc)
agg <- aggregate(Emissions ~ year, data = coal_nei, FUN = sum, na.rm = TRUE)

png("plot4.png", width = 650, height = 450)
p <- ggplot(agg, aes(x = factor(year), y = Emissions / 1e5)) +
  geom_bar(stat = "identity", fill = "steelblue", width = 0.6) +
  labs(
    x = "Year",
    y = "Total PM2.5 Emissions (100,000 Tons)",
    title = "US Coal Combustion PM2.5 Emissions (1999–2008)"
  ) +
  theme_bw()
print(p)
dev.off()
