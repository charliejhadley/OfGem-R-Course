dinosaurs |> 
  ggplot() + 
  geom_segment(aes(x = start,
                   xend = end,
                   y = period,
                   yend = period,
                   colour = period),
               linewidth = 20,
               show.legend = FALSE) +
  labs(
    title = "Dinosaur Time Periods",
    x = "Time (Years Ago)",
    y = "Scientific Period") +
  scale_x_continuous(
    label = function(x){scales::label_number(scale = 1e-6, 
                                             suffix = " Mn")(abs(x))}
  )

dinosaurs |> 
  ggplot() + 
  geom_segment(aes(x = start,
                   xend = end,
                   y = period,
                   yend = period,
                   colour = period),
               linewidth = 20,
               show.legend = FALSE) +
  labs(
    title = "Dinosaur Time Periods",
    x = "Time (Years Ago)",
    y = "Scientific Period") +
  scale_x_continuous(
    label = scales::label_number(scale = -1e-6, 
                                             suffix = " Mn")
  )

