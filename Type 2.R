# Example text
text <- c(
  "I love this product, it's amazing!",
  "This movie is so boring, I hated it.",
  "The weather today is perfect.",
  "I feel so happy and excited."
)

# Perform sentiment analysis
results <- sentiment_analysis(text)

# Plot sentiment scores using ggplot2
ggplot(results, aes(x = Sentence, y = SentimentScore)) +
  geom_bar(stat = "identity", fill = "skyblue", width = 0.5) +
  labs(title = "Sentiment Analysis", x = "Sentence", y = "Sentiment Score")
