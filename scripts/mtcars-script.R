library(tidyverse)

# Load the data
df <- mtcars %>% 
  rownames_to_column(var = "model") %>% 
  as_tibble()

write.csv(df, 
          "data/mtcars.csv", 
          row.names = FALSE)

# dibujar
mtcars_plot <- ggplot(df, aes(x = wt, y = mpg)) +
  geom_point() +
  labs(title = "MPG vs Weight",
       x = "Weight (wt)",
       y = "Miles Per Gallon (mpg)") +
  theme_minimal()

# guardar el gráfico en la carpeta "outputs"
ggsave("outputs/mtcars_plot.png", width = 6, height = 4)

# modelo lineal: consumo frente a peso
model <- lm(mpg ~ wt, data = df)
