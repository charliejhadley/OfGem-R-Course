dinosaurs %>% 
  ggplot() + 
  geom_segment(aes(x= start,
                   xend = end,
                   y=period,
                   yend = period,
                   colour = period),
               show.legend = TRUE,
               size = 20) +
  labs(title = "dianosours in different periods",
       x = "Years since today",
       y = "Name of period") + 
  scale_x_continuous(label = scales::label_dollar(scale = 1E-6,
                                                  
                                                  suffix = "Million years", 
                                                  
                                                  prefix = "£")) +
                       scale_colour_manual(values = c("Triassic Period" = "blue", 
                                                      "Late Triassic Period"= "pink", 
                                                      "Late Jurassic Period" = "red" , 
                                                      "Jurassic Period" = "green"))
 