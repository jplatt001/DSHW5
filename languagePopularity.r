# Load necessary packages
library(readr)
library(dplyr)
library(ggplot2)




# Load the dataset
data <- read_csv("stack_overflow_data.csv")







# Start coding here
# Use as many cells as you like!




r_2020 <- data %>%
  filter(year == 2020, tag == "r") %>%        
  mutate(percentage = (num_questions / year_total) * 100)   

r_2020






highest_tags <- data %>%
  filter(year >= 2015 & year <= 2020) %>%       
  group_by(tag) %>%                            
  summarise(total_questions = sum(num_questions)) %>%  
  arrange(desc(total_questions)) %>%          
  slice_head(n = 5) %>%                     
  select(tag)                                


highest_tags





top_data <- data %>%
  filter(tag %in% highest_tags$tag)


ggplot(top_data, aes(x = year, y = num_questions, color = tag)) +
  geom_line(size = 1.2) +
  labs(title = "Top 5 Programming Languages on Stack Overflow (2015–2020)",
       x = "Year",
       y = "Number of Questions",
       color = "Tag") +
  theme_minimal()


