# Basic descriptive analysis using base R and ggplot2.
library(ggplot2)
d <- read.csv("data/balance.csv")
d$visit <- factor(d$visit, levels = c("V1", "V5", "V6"))
means <- aggregate(value ~ metric + visit + limb + vision, d, mean)
sds <- aggregate(value ~ metric + visit + limb + vision, d, sd)
medians <- aggregate(value ~ metric + visit + limb + vision, d, median)
summary <- means
names(summary)[5] <- "Mean"
summary$SD <- sds$value
summary$Median <- medians$value
summary$n <- 7
write.csv(summary, "outputs/descriptive_summary.csv", row.names = FALSE)

# Example: injured-limb eyes-closed stance duration.
st <- subset(d, metric == "ST" & limb == "injured" & vision == "C")
plot <- ggplot(st, aes(visit, value, group = subject, color = subject)) +
  geom_line() + geom_point() + theme_minimal() +
  labs(x = "Visit", y = "Stance duration (s)")
ggsave("outputs/stance_trajectories.png", plot, width = 9, height = 5)

# Change = V6 minus V1, calculated within the same participant.
v1 <- subset(st, visit == "V1", select = c(subject, value))
v6 <- subset(st, visit == "V6", select = c(subject, value))
changes <- merge(v1, v6, by = "subject", suffixes = c("_V1", "_V6"))
changes$Change <- changes$value_V6 - changes$value_V1
write.csv(changes, "outputs/stance_changes.csv", row.names = FALSE)
print(summary)
print(changes)
