##############################################################################
#                               -theme_rad-                                  #   
#             Create and Setup R-Styles adherent to FEMA | RAD standards     #
# Author: FEMA-SPAS >> Colin T. Annand                                       #
# Date: 08.14.25                                                             #
# Purpose: Create a standard themeing that can be used across products.      #
##############################################################################

## Opening message for new users
message(cat(paste( sep = "\n", 
                   "You loaded \033[1;4;32mtheme_rad_v2.0\033[0m - \033[1;3;31;43mRADical!\033[0m",
                   "In 2.0, type `.rad_colors` and `.rad_palettes` to see the hidden color lists.",
                   "Main fn() are visible, try (1) to see your options!",
                   "\t (1 ) \033[1;3;32muse theme_set(theme_rad()) to initialize our style\033[0m",
                   "\t (1a) \033[1;3;34mwhat_are_my_rad_colors()\033[0m",
                   "\t (2 ) \033[1;3;35mrad_scale_color() generalized function\033[0m",
                   "\t (2a) \033[1;3;35mrad_fill_color() generalized function\033[0m",
                   "\t (2b) \033[1;3;34margs(name =''  '', type = ''discrete'', ''continuous'')\033[0m",
                   "\t (3a) \033[1;3;35mrad_pick_disc_color()\033[0m  >>older versions",
                   "\t (3b) \033[1;3;35mrad_pick_cont_color()\033[0m",
                   "\t (3c) \033[1;3;35mrad_pick_disc_fill()\033[0m",
                   "\t (3d) \033[1;3;35mrad_pick_cont_fill()\033[0m")))

## ^^Text Styling ^^
#\033[ starts the ANSI escape sequence.
#      1 makes the text bold.
#      3 makes the text italic.
#      31 sets the text color to red (you can replace 31 with other color codes, e.g., 32 for green, 34 for blue, etc.).
#      \033[0m resets the text style to default.

#CTA Update: Using LIST (with named elements) for 'rad_colors$primary' style indexing...
# Uses HIDDEN elements as to not crowd the R data environment
# adds FUNCTION to show colors and names (the hidden values)

#Define RAD branded color sets
.rad_colors <- list("primary_colors" = c("#005287", "#c1c2c4", "#5a5c5d", "#c42032", "#0278af", "#5d9741"),
                  "secondary_colors" = c("#685786", "#00354e", "#6ca6a5", "#f47820", "#ffcc05"),
                  "combined_colors" = c("#005287", "#c1c2c4", "#5a5c5d", "#c42032", "#0278af", "#5d9741", 
                                        "#685786", "#00354e", "#6ca6a5", "#f47820", "#ffcc05")
                  )

.rad_color_names = names(.rad_colors) #creates a HIDDEN list

# Create continuous palettes for different colors
.rad_palettes <- list(
  "palette_blue" = c("#005287", "#3e7ca6", "#7aa5c0", "#b7cedd", "#d6e3ec"),
  "palette_grey" = c("#c1c2c4", "#cfd1d2", "#dedfe0", "#edeeee", "#f5f5f6"),
  "palette_red" = c("#c42032", "#d24c62", "#e18493", "#eebdc4", "#f6d9de"),
  "palette_blue2" = c("#0278af", "#3c98c1", "#7ab9d5", "#b9d9e8", "#d6e9f2"),
  "palette_green" = c("#5d9741", "#85b063", "#aac994", "#d2e2c6", "#e4eddd"),
  "palette_purple" = c("#685786","#86789e","#a49ab5","#c3bbcf","#e1dde6","#4e4265","#312a3b","#0e0316"),
  "palette_darkblue" = c("#00354e","#335d71","#668695","#99aeb8","#cdd8dc","#002c43","#001228","#000019"),
  "palette_teal" = c("#6ca6a5","#89b8b8","#a7cac9","#c5dbdb","#e1eceb","#5a8c8b","#467170","#264848"),
  "palette_orange" = c("#f47820","#f79339","#fdc16a","#fdc99a","#fee4cd","#c96419","#a14f0c","#692e00"),
  "palette_yellow" = c("#ffcc05","#ffd535","#fee065","#fee998","#fff5cc","#d2a909","#a78702","#6c5700"),
  "palette_rb_contrast" = c("#c42032", "#005287", "#d24c62", "#3e7ca6", "#e18493", "#7aa5c0", "#eebdc4", "#b7cedd", "#f6d9de", "#d6e3ec")
  )

.rad_palette_names = names(.rad_palettes) #creates a HIDDEN list

# All colors sets (used in the generalized function... )
.rad_all_color_sets = list("primary_colors" = c("#005287", "#c1c2c4", "#5a5c5d", "#c42032", "#0278af", "#5d9741"),
                      "secondary_colors" = c("#685786", "#00354e", "#6ca6a5", "#f47820", "#ffcc05"),
                      "combined_colors" = c("#005287", "#c1c2c4", "#5a5c5d", "#c42032", "#0278af", "#5d9741", 
                                            "#685786", "#00354e", "#6ca6a5", "#f47820", "#ffcc05"),
                      "palette_blue" = c("#005287", "#3e7ca6", "#7aa5c0", "#b7cedd", "#d6e3ec"),
                      "palette_grey" = c("#c1c2c4", "#cfd1d2", "#dedfe0", "#edeeee", "#f5f5f6"),
                      "palette_red" = c("#c42032", "#d24c62", "#e18493", "#eebdc4", "#f6d9de"),
                      "palette_blue2" = c("#0278af", "#3c98c1", "#7ab9d5", "#b9d9e8", "#d6e9f2"),
                      "palette_green" = c("#5d9741", "#85b063", "#aac994", "#d2e2c6", "#e4eddd"),
                      "palette_purple" = c("#685786","#86789e","#a49ab5","#c3bbcf","#e1dde6","#4e4265","#312a3b","#0e0316"),
                      "palette_darkblue" = c("#00354e","#335d71","#668695","#99aeb8","#cdd8dc","#002c43","#001228","#000019"),
                      "palette_teal" = c("#6ca6a5","#89b8b8","#a7cac9","#c5dbdb","#e1eceb","#5a8c8b","#467170","#264848"),
                      "palette_orange" = c("#f47820","#f79339","#fdc16a","#fdc99a","#fee4cd","#c96419","#a14f0c","#692e00"),
                      "palette_yellow" = c("#ffcc05","#ffd535","#fee065","#fee998","#fff5cc","#d2a909","#a78702","#6c5700"),
                      "palette_rb_contrast" = c("#c42032", "#005287", "#d24c62", "#3e7ca6", "#e18493", "#7aa5c0", "#eebdc4", "#b7cedd", "#f6d9de", "#d6e3ec")
)
                      
.rad_all_names = names(.rad_all_color_sets)

##----------------
#Palette Functions
##----------------

rad_palettes = function(name, type = c("discrete", "continuous"), all_palettes = .rad_all_color_sets, n){
  name = match.arg(arg = name, choices = .rad_all_names, several.ok = FALSE)
  
  palette = .rad_all_color_sets[[name]] #select palette
  
  if (missing(n)) {  #default to all
    n = length(palette)
  }
  
  type = match.arg(type, several.ok = FALSE) #default to discrete

  out = switch(type,
               continuous = grDevices::colorRampPalette(palette)(n),
               discrete = palette[1:n])
  
  structure(out, name = name, type=type, class = "palette")
}

rad_scale_color = function(name, type = c("discrete", "continuous")) {
   if (missing(name)){  #default to primary - #name = match.arg(name)##if we want to be able to select multiple palettes...
     name = "primary_colors"
  }#name and type have defaults
  ggplot2::scale_color_manual(values = rad_palettes(name = name, type = type))
}


rad_pick_color = function(name, type = c("discrete", "continuous")) {
  if (missing(name)){  #default to primary - #name = match.arg(name)##if we want to be able to select multiple palettes...
    name = "primary_colors"
  }#name and type have defaults
  switch(type,
         discrete = ggplot2::scale_color_manual(values = rad_palettes(name = name, type = type)),
         continuous = ggplot2::scale_color_gradientn(palette = rad_palettes(name = name, type=type))
  )
}

rad_scale_fill = function(name, type = c("discrete", "continuous")) {
  #name = match.arg(name, several.ok = FALSE)
  if (missing(name)){  #default to primary - #name = match.arg(name)##if we want to be able to select multiple palettes...
    name = "primary_colors"
  }
  ggplot2::scale_fill_manual(values = rad_palettes(name = name, type = type))
}


# palette_blue <- c("#005287", "#3e7ca6", "#7aa5c0", "#b7cedd", "#d6e3ec")
# palette_grey <- c("#c1c2c4", "#cfd1d2", "#dedfe0", "#edeeee", "#f5f5f6")
# palette_red <- c("#c42032", "#d24c62", "#e18493", "#eebdc4", "#f6d9de")
# palette_blue2 <- c("#0278af", "#3c98c1", "#7ab9d5", "#b9d9e8", "#d6e9f2")
# palette_green <- c("#5d9741", "#85b063", "#aac994", "#d2e2c6", "#e4eddd")
# palette_purple <- c("#685786","#86789e","#a49ab5","#c3bbcf","#e1dde6","#4e4265","#312a3b","#0e0316")
# palette_darkblue <- c("#00354e","#335d71","#668695","#99aeb8","#cdd8dc","#002c43","#001228","#000019")
# palette_teal <- c("#6ca6a5","#89b8b8","#a7cac9","#c5dbdb","#e1eceb","#5a8c8b","#467170","#264848")
# palette_orange <- c("#f47820","#f79339","#fdc16a","#fdc99a","#fee4cd","#c96419","#a14f0c","#692e00")
# palette_yellow <- c("#ffcc05","#ffd535","#fee065","#fee998","#fff5cc","#d2a909","#a78702","#6c5700")
# Create contrast palettes
#palette_rb_contrast <- c("#c42032", "#005287", "#d24c62", "#3e7ca6", "#e18493", "#7aa5c0", "#eebdc4", "#b7cedd", "#f6d9de", "#d6e3ec")


##--------------------------
# Custom ggplot theme based on RAD branding with color palettes
##--------------------------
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

# Custom ggplot theme based on RAD branding with color palettes - ADJUSTS TEXT NATIVELY
theme_rad_resizefont <- function() {
  theme_minimal(base_family = "Segoe UI") + 
    theme(
      # Title styling
      plot.title = element_text(
        family = "Segoe UI", face = "bold", size = rel(1.25), color = "#005287", hjust = 0.5, margin = margin(b = 10)
      ),
      # Subtitle styling
      plot.subtitle = element_text(
        family = "Segoe UI", size = rel(1), color = "#5a5c5d", hjust = 0.5, margin = margin(b = 10)
      ),
      # Axis title styling
      axis.title = element_text(
        family = "Segoe UI", size = rel(.9), color = "#005287", face = "bold"
      ),
      # Axis text styling
      axis.text = element_text(
        family = "Segoe UI", size = rel(.75), color = "#5a5c5d"
      ),
      # Legend title and text styling
      legend.title = element_text(
        family = "Segoe UI", size = rel(.75), color = "#005287", face = "bold"
      ),
      legend.text = element_text(
        family = "Segoe UI", size = rel(.65), color = "#5a5c5d"
      ),
      # Panel background color
      panel.background = element_rect(fill = "#ffffff", color = NA),
      # Grid lines styling
      panel.grid.major = element_line(color = "#c1c2c4"),  # Light grey grid lines
      panel.grid.minor = element_blank(),  # No minor grid lines
      # Strip background for facet labels
      strip.background = element_rect(fill = "#0278af", color = "#005287"),
      strip.text = element_text(family = "Segoe UI", size = rel(.9), color = "#ffffff", face = "bold")
    )
}


#CTA Update: Grouped Function 
what_are_my_rad_colors <- function(output = c("plot_them", "print_them")){
  require(ggplot2)
  require(dplyr)
  #make DF
  rcl <- length(unlist(.rad_colors))
  rpl <- length(unlist(.rad_palettes))
  
  df <- data.frame("type" = c(rep("color_discrete", rcl), rep("color_gradient", rpl)),
                   "set" = c(rep("primary_colors",5), rep("secondary_colors",6), rep("combined_colors",11),
                             sapply(.rad_palette_names[1:5], rep, 5), 
                             sapply(.rad_palette_names[6:10], rep, 8), 
                             rep("palette_rb_contrast",10)),
                   "hexes" = c(unlist(.rad_colors), unlist(.rad_palettes)),
                   "index" = c(unlist(sapply(.rad_colors, FUN = function(i){1:length(i)})), 
                               unlist(sapply(.rad_palettes, FUN = function(i){1:length(i)}))))
  
  output = match.arg(output, several.ok = FALSE)
  #make plot if TRUE
  if(output=="plot_them"){
    p <- ggplot(df, aes(x=index, y=set))+
      geom_tile(aes(width=2, height=1), fill=df$hexes, color="white")+
      theme_rad()+
      theme(legend.position = "none")+
      labs(title = "RAD Color Sets", subtitle = "each set is an argument for pick_rad() functions", x="")
    return(p)
  }
  
  if(output=="print_them"){
    return(c(.rad_colors, .rad_palettes))
  }
}

.rad_colors$primary_colors

################ Discrete Color Palettes
rad_pick_disc_color <- function(color_set = c("primary_colors","secondary_colors","combined_colors")){
  color_set = match.arg(color_set, several.ok = TRUE)
  scale_color_manual(values = .rad_colors[[color_set]])
}

rad_pick_disc_fill <- function(color_set = .rad_color_names) {
  color_set = match.arg(color_set, several.ok = FALSE)
  scale_fill_manual(values = .rad_colors[[color_set]])
}

#need to make a set of colors for DISCRETE and for CONT
#unlist(.rad_color_names)
#.rad_color_names

# Function for applying custom discrete color palette (CONTRAST)
rad_contrast_color <- function() {
  scale_color_manual(values = .rad_palettes$palette_rb_contrast)
}


############### Continuous Color Palettes

# Functions for applying custom continuous color palettes
rad_pick_cont_color <- function(color_set = .rad_palette_names, reverse = FALSE) {
  color_set = match.arg(color_set, several.ok = FALSE)
  color_set = ifelse(reverse==TRUE, rev(.rad_palettes[[color_set]]), .rad_palettes[[color_set]])
  scale_color_gradientn(colors = color_set)
}
  #eval(parse(
  #  text = paste0("scale_color_gradientn(colors = .rad_palettes$",color_set,")")
  #))
  #scale_color_gradientn(colors = rad_palettes$palette_blue)

rad_pick_cont_fill <- function(color_set = .rad_palette_names) {
  color_set = match.arg(color_set, several.ok = FALSE)
  scale_fill_gradientn(colors = .rad_palettes[[color_set]])
  #scale_fill_continuous("gradient", type = .rad_palettes[[color_set]])
  #eval(parse(
  #  text = paste0("scale_fill_gradientn(colors = .rad_palettes$",color_set,")")
  #))
  #scale_fill_gradientn(colors = rad_palettes$palette_blue)
}




