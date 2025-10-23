install.packages("wordcloud")
library(wordcloud)
library(wordcloud2)
w <- sort(rowSums(tdm), decreasing = TRUE)
set.seed(123)
wordcloud(words = names(w),
          freq = w,
          max.words = 150,
          random.order = F,
          min.freq = 5,
          colors = brewer.pal(8, 'Dark2'),
          scale = c(5, 0.3),
          rot.per = 0.7)

library(wordcloud2)
w <- data.frame(names(w), w)
colnames(w) <- c('word', 'freq')
wordcloud2(w,
           size = 0.7,
           shape = 'diamond', #'cardioid', 'diamond', 'triangle-forward', 'triangle', 'pentagon', and 'star'
           rotateRatio = 0.5,
           minSize = 1)