# generate a true distribution
library(ggplot2)
# parabola (quadratic)
x1 = seq(-5, 0.1, 0.1)
y1 = x1^2 + 10*x1 + log(0.1) + 5 - 10*0.1 - 0.1^2
mydf = data.frame(exposure = x1, outcome = y1)  

# logarithmic increase
x2 = seq(0.1, 30, 0.1)
y2 = log(x3) + 5
df2 = data.frame(exposure = x2, outcome = y2)

df = rbind(mydf, df2)
ggplot(aes(x = exposure, y = outcome), data = df) + 
  geom_point() + 
  theme_bw()

# Sample a number of ways
# sample 1: even in x and even in y
samp1 = sample_n(df, nrow(df)*2/3, replace = TRUE)

# sample 2: even in x
samp2 = sample_n(df, nrow(df)*2/3, )