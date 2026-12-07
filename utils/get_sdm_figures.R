here::i_am("READ-EDAB-CVA2.0Manual/utils/get_sdm_figures.R")

species_names <- c(
  "American Lobster",
  "Atlantic cod",
  "Atlantic croaker",
  "Atlantic halibut",
  "Atlantic herring",
  "Atlantic mackerel",
  "Atlantic Menhaden",
  "Atlantic sea scallop",
  "Atlantic surfclam",
  "Atlantic wolffish",
  "Black sea bass",
  "Blue Crab",
  "Bluefin Tuna",
  "Bluefish",
  "Blueline tilefish",
  "Butterfish",
  "Chub mackerel",
  "Cobia",
  "Eastern Oyster",
  "Golden tilefish",
  "Haddock",
  "Longfin squid",
  "Monkfish",
  "Northern Quahog",
  "Ocean pout",
  "Ocean quahog",
  "Pollock",
  "Red Drum",
  "Scup",
  "Shortfin squid",
  "Smooth dogfish",
  # "Softshell clam",
  "Spanish mackerel",
  "Spiny dogfish",
  "Striped bass",
  "Summer flounder",
  "Tautog",
  "White hake",
  "Windowpane flounder",
  "Winter flounder",
  "Witch flounder",
  "Yellowtail flounder"
)

source(here::here("READ-EDAB-CVA2.0Manual/utils/gather_figures.R"))

for(x in species_names){
  
  # 1. Define the configurations (the right side) as an unnamed list
  my_sources <- list(
    
    # SDMs
    list(dir = here::here("SDMs", gsub(' ', '', x), "figures"),
         id = "r20250715", 
         contains = c('hist_residuals', 'mean_residuals_ENSEMBLE', 'mean_SDM_annual', 'mean_SDM_monthly', 'variable_importance', 'effort_grid'))
  )
  
  # Run the function
  gather_figures(
    source_mapping = my_sources,
    target_dir = here::here('READ-EDAB-CVA2.0Manual', 'figures', x)
  )
  
  print(x)
  
}
