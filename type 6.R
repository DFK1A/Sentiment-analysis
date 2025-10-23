library(syuzhet)
library(lubridate)
library(ggplot2)
library(scales)
library(reshape2)
library(dplyr)

apple <- read.csv("Data1.csv", header = T)

tweets <- iconv(apple$text)

s <- get_nrc_sentiment(tweets) #takes time
# If error: (tweets, cl = NULL, language = "english", lowercase =F)

barplot(colSums(s),
        las = 2,
        col = rainbow(10),
        ylab = 'Count',
        main = 'Sentiment Scores Tweets')

library(reshape2)
# If error : library(tidytext)
w %>%
  inner_join(get_sentiments("bing")) %>%
  count(word, sentiment, sort = TRUE) %>%
  acast(word ~ sentiment, value.var = "n", fill = 0) %>%
  comparison.cloud(colors = c("red", "green"),
                   max.words = 100)