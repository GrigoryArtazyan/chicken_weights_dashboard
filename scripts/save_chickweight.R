# Extract ChickWeight from R datasets package and save to data folder
chick_weight <- as.data.frame(datasets::ChickWeight)
dir.create("data", showWarnings = FALSE)
write.csv(chick_weight, "data/chick_weight.csv", row.names = FALSE)
