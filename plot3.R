library(ggplot2)

NEI <- readRDS("summarySCC_PM25.rds")
baltimore <- subset(NEI, fips == "24510")
agg <- aggregate(Emissions ~ year + type, data = baltimore, FUN = sum, na.rm = TRUE)

png("plot3.png", width = 700, height = 500)
p <- ggplot(agg, aes(x = factor(year), y = Emissions, fill = type)) +
  geom_bar(stat = "identity") +
  facet_wrap(~ type, scales = "free_y") +
  labs(
    x = "Year",
    y = "Total PM2.5 Emissions (Tons)",
    title = "Baltimore City PM2.5 Emissions by Source Type (1999–2008)"
  ) +
  theme_bw() +
  theme(legend.position = "none")
print(p)
dev.off()
