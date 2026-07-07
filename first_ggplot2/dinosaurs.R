library("tidyverse")

dinosaurs <- tribble(
  ~period, ~start, ~end,
  "Triassic Period", -251e6, -225e6,
  "Late Triassic Period", -225e6, -200e6,
  "Jurassic Period", -200e6, -150e6,
  "Late Jurassic Period", -150e6, -145e6
)

dinosaurs |> 
  ggplot() +
  geom_segment(aes(x = start,
                   xend = end,
                   y = period,
                   yend = period,
                   colour = period),
               size = 20) +
  guides(colour = guide_none())

# Another way to turn off legends

dinosaurs |> 
  ggplot() +
  geom_segment(aes(x = start,
                   xend = end,
                   y = period,
                   yend = period,
                   colour = period),
               size = 20,
               show.legend = FALSE)

# Tasks!
# 1. Make those axes useful to Daire's kids
# 2. Add labels
# 3. Title

dinosaurs |> 
  ggplot() +
  geom_segment(aes(x = start,
                   xend = end,
                   y = period,
                   yend = period,
                   colour = period),
               size = 20,
               show.legend = FALSE) +
  geom_vline(xintercept = 0) +
  geom_text(x = -10E6, y = 2, label = "Minecraft launched",
            angle = 90) +
  scale_x_continuous(labels = scales::label_number(scale = 1E-6, suffix = " million years")) +
  labs(x = "",
       y = "",
       title = "When did the different dinosaur generations live?") +
  scale_colour_manual(values = as.character(colours_ofgem[1, 1:4]))


