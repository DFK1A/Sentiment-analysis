# Install required packages
install.packages("tidyverse")
install.packages("syuzhet")


# Load required libraries
library(tidyverse)
library(syuzhet)

# Define a function for sentiment analysis
sentiment_analysis <- function(text) {
  # Perform sentiment analysis
  sentiment_scores <- get_sentiment(text)
  
  # Create a data frame with sentiment scores
  sentiment_data <- data.frame(
    Sentence = text,
    SentimentScore = sentiment_scores
  )
  
  # Return the sentiment data
  return(sentiment_data)
}
