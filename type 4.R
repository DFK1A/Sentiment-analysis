# Sort by decreasing value of frequency
tdm_v <- sort(rowSums(tdm), decreasing=TRUE)
tdm_d <- data.frame(word = names(tdm_v),freq=tdm_v)
# Display the top 5 most frequent words
head(tdm_d, 10)

# Plot the most frequent words
barplot(tdm_d[1:10,]$freq, las= 2, names.arg = tdm_d[1:10,]$word,
        col = "lightgreen", main ="Top 10 most frequent words",
        ylab = "word frequencies")

w <- rowSums(tdm)
w <- subset(w, w>=25)
barplot(w,
        las = 2,
        col = rainbow(50),
        ylab = `Count`,
        main = `Words Frequency`)