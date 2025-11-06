# Define RAD's branded color palette
primary_colors <- c("#005287", "#c1c2c4", "#5a5c5d", "#c42032", "#0278af", "#5d9741")
secondary_colors <- c("#685786", "#00354e", "#6ca6a5", "#f47820", "#ffcc05")
combined_colors <- c(primary_colors, secondary_colors)

# Create continuous palettes for different colors
palette_blue <- c("#005287", "#3e7ca6", "#7aa5c0", "#b7cedd", "#d6e3ec")
palette_grey <- c("#c1c2c4", "#cfd1d2", "#dedfe0", "#edeeee", "#f5f5f6")
palette_red <- c("#c42032", "#d24c62", "#e18493", "#eebdc4", "#f6d9de")
palette_blue2 <- c("#0278af", "#3c98c1", "#7ab9d5", "#b9d9e8", "#d6e9f2")
palette_green <- c("#5d9741", "#85b063", "#aac994", "#d2e2c6", "#e4eddd")
palette_purple <- c("#685786","#86789e","#a49ab5","#c3bbcf","#e1dde6","#4e4265","#312a3b","#0e0316")
palette_darkblue <- c("#00354e","#335d71","#668695","#99aeb8","#cdd8dc","#002c43","#001228","#000019")
palette_teal <- c("#6ca6a5","#89b8b8","#a7cac9","#c5dbdb","#e1eceb","#5a8c8b","#467170","#264848")
palette_orange <- c("#f47820","#f79339","#fdc16a","#fdc99a","#fee4cd","#c96419","#a14f0c","#692e00")
palette_yellow <- c("#ffcc05","#ffd535","#fee065","#fee998","#fff5cc","#d2a909","#a78702","#6c5700")

# Custom ggplot theme based on RAD branding with color palettes
theme_rad <- function() {
  theme_minimal(base_family = "Segoe UI") + 
    theme(
      # Title styling
      plot.title = element_text(
        family = "Segoe UI", face = "bold", size = 16, color = "#005287", hjust = 0.5, margin = margin(b = 10)
      ),
      # Subtitle styling
      plot.subtitle = element_text(
        family = "Segoe UI", size = 14, color = "#5a5c5d", hjust = 0.5, margin = margin(b = 10)
      ),
      # Axis title styling
      axis.title = element_text(
        family = "Segoe UI", size = 14, color = "#005287", face = "bold"
      ),
      # Axis text styling
      axis.text = element_text(
        family = "Segoe UI", size = 12, color = "#5a5c5d"
      ),
      # Legend title and text styling
      legend.title = element_text(
        family = "Segoe UI", size = 12, color = "#005287", face = "bold"
      ),
      legend.text = element_text(
        family = "Segoe UI", size = 10, color = "#5a5c5d"
      ),
      # Panel background color
      panel.background = element_rect(fill = "#ffffff", color = NA),
      # Grid lines styling
      panel.grid.major = element_line(color = "#c1c2c4"),  # Light grey grid lines
      panel.grid.minor = element_blank(),  # No minor grid lines
      # Strip background for facet labels
      strip.background = element_rect(fill = "#0278af", color = "#005287"),
      strip.text = element_text(family = "Segoe UI", size = 14, color = "#ffffff", face = "bold")
    )
}

################ Discrete Color Palettes

# Function for applying custom discrete color palette (primary)
scale_color_rad_discrete <- function() {
  scale_color_manual(values = primary_colors)
}

# Function for applying custom discrete color palette (secondary)
scale_color_rad_secondary <- function() {
  scale_color_manual(values = secondary_colors)
}

# Function for applying custom discrete color palette (combined primary + secondary)
scale_color_rad_combined <- function() {
  scale_color_manual(values = combined_colors)
}

# Function for applying custom discrete color palette (blue)
scale_color_rad_blue <- function() {
  scale_color_manual(values = palette_blue)
}

############### Continuous Color Palettes

# Functions for applying custom continuous color palettes
scale_color_rad_continuous_blue <- function() {
  scale_color_gradientn(colors = palette_blue)
}

scale_color_rad_continuous_grey <- function() {
  scale_color_gradientn(colors = palette_grey)
}

scale_color_rad_continuous_red <- function() {
  scale_color_gradientn(colors = palette_red)
}

scale_color_rad_continuous_blue2 <- function() {
  scale_color_gradientn(colors = palette_blue2)
}

scale_color_rad_continuous_green <- function() {
  scale_color_gradientn(colors = palette_green)
  
}

scale_color_rad_continuous_purple <- function() {
  scale_color_gradientn(colors = palette_purple)
}

scale_color_rad_continuous_darkblue <- function() {
  scale_color_gradientn(colors = palette_darkblue)
}

scale_color_rad_continuous_teal <- function() {
  scale_color_gradientn(colors = palette_teal)
}

scale_color_rad_continuous_orange <- function() {
  scale_color_gradientn(colors = palette_orange)
}

scale_color_rad_continuous_yellow <- function() {
  scale_color_gradientn(colors = palette_yellow)
}




