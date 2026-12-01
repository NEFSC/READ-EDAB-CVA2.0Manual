### load in metrics, feeding and habitat guilds
metrics <- read.csv('species_evaluation_metrics.csv')
feeding <- read.csv('feeding_guilds.csv')
habitat <- read.csv('habitat_guilds.csv')
sources <- read.csv('sources.csv')

### set up variable dataframe
varDF <- data.frame(
  Long.Name = c(
    'Bottom Temperature',
    'Bottom Oxygen',
    'Sea Water Salinity at Sea Floor',
    'Bottom Aragonite Solubility',
    'Sea Surface Temperature',
    'Sea Surface Salinity',
    'Surface pH',
    'Mixed layer depth (delta rho = 0.03)',
    'Diazotroph new (NO3-based) prim. prod. integral in upper 100m',
    'Small phyto. new (NO3-based) prim. prod. integral in upper 100m',
    'Medium phyto. new (NO3-based) prim. prod. integral in upper 100m',
    'Large phyto. new (NO3-based) prim. prod. integral in upper 100m',
    'Small zooplankton nitrogen biomass in upper 100m',
    'Medium zooplankton nitrogen biomass in upper 100m',
    'Large zooplankton nitrogen biomass in upper 100m',
    'Water column net primary production vertical integral',
    'Downward Flux of Particulate Organic Carbon'
  ),
  Short.Name = c(
    'bottomT',
    'bottomO2',
    'bottomS',
    'bottomArg',
    'surfaceT',
    'surfaceS',
    'surfacepH',
    'MLD',
    'diazPP',
    'smallPP',
    'mediumPP',
    'largePP',
    'smallZoo',
    'mediumZoo',
    'largeZoo',
    'intNPP',
    'POC'
  )
)

### set up data source dataframe
sourceDF <- data.frame(
  Long.Name = c(
    'NEFSC Bottom Trawl',
    'NEFSC Observer Program',
    'Maine-New Hampshire Inshore Trawl Survey',
    'Massachusetts Division of Marine Fisheries Bottom Trawl Survey',
    'Long Island Sound Trawl Survey',
    'New York Nearshore Trawl Survey',
    'New Jersey Ocean Stock Assessment Survey',
    'Delaware State Trawl Surveys',
    'Northeast Area Monitoring and Assessment Program (NEAMAP) and Chesapeake Bay Multispecies Monitoring and Assessment Program (ChesMMAP)',
    'Additional trawl and tagging data from the Highly Migratory Species Program',
    'NEFSC Gulf of Maine Long Line Survey',
    'NEFSC Northern Shrimp Survey',
    'SEFSC Gillnet Observer Program',
    'SEFSC Pelagic Observer Program',
    'SEFSC Logbook Program',
    'NMFS Large Pelagics Survey',
    'Northeast Area Monitoring and Assessment Program (NEAMAP) and Chesapeake Bay Multispecies Monitoring and Assessment Program (ChesMMAP)',
    'Massachusetts Division of Marine Fisheries Bottom Trawl Survey',
    'NEFSC Atlantic Surfclam and Ocean Quahog Survey'
  ),
  Short.Name = c(
    'Survey',
    'Observer',
    'MENH',
    'MA',
    'CT',
    'NY',
    'NJ',
    'DE',
    'NEAMAP',
    "HMS",
    'GOM LL',
    'Shrimp',
    'GOP',
    'POP',
    "LOGBOOK",
    "LPS",
    'NEAMAP-BFT',
    'MA-BFT',
    "Clam"
  )
)

species_names <- c(
  "American lobster",
  "Atlantic cod",
  "Atlantic croaker",
  "Atlantic halibut",
  "Atlantic herring",
  "Atlantic mackerel",
  "Atlantic menhaden",
  "Atlantic sea scallop",
  "Atlantic surfclam",
  "Atlantic wolffish",
  "Black sea bass",
  "Blue crab",
  "Bluefin tuna",
  "Bluefish",
  "Blueline tilefish",
  "Butterfish",
  "Chub mackerel",
  "Cobia",
  "Eastern oyster",
  "Golden tilefish",
  "Haddock",
  "Longfin squid",
  "Monkfish",
  "Northern Quahog",
  "Ocean pout",
  "Ocean quahog",
  "Pollock",
  "Red drum",
  "Scup",
  "Shortfin squid",
  "Smooth dogfish",
  "Softshell clam",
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

sci_names <- c(
  "Homarus americanus",
  "Gadus morhua",
  "Micropogonias undulates",
  "Hippoglossus hippoglossus",
  "Clupea harengus",
  'Scomber scombrus',
  'Brevoortia tyrannus',
  'Placopecten magellanicus',
  'Spisula solidissima',
  'Anarhichas lupus',
  'Centropristis striata',
  'Callinectes sapidus',
  'Thunnus thynnus',
  'Pomatomus saltatrix',
  'Caulolatilus microps',
  'Peprilus triacanthus',
  'Scomber colias',
  'Rachycentron canadum',
  'Crassostrea virginica',
  'Lopholatilus chamaeleonticeps',
  'Melanogrammus aeglefinus',
  'Doryteuthis (Amerigo) pealeii',
  'Lophius americanus',
  'Mercenaria mercenaria',
  'Zoarces americanus',
  'Arctica islandica',
  'Pollachius virens',
  'Sciaenops ocellatus',
  'Stenotomus chrysops',
  'Illex illecebrosus',
  'Mustelus canis',
  'Mya arenaria',
  'Scomberomorus maculatus',
  'Squalus acanthias',
  'Morone saxatilis',
  'Paralichthys dentatus',
  'Tautoga onitis',
  'Urophycis tenuis',
  'Scophthalmus aquosus',
  'Pseudopleuronectes americanus',
  'Glyptocephalus cynoglossus',
  'Limanda ferruginea'
)

create_child <- function(species_name, scientific_name) {
  filename <- here::here("chapters", 'sdm', paste0(species_name, ".qmd"))
  file.create(filename)
  
  # knit_expand accepts both variables as parameters
  content <- knitr::knit_expand(
    file = here::here("utils/child_doc.qmd"),
    species = species_name,
    scientific_name = scientific_name
  )
  
  # writeLines automatically creates/overwrites the file
  writeLines(text = content, con = filename)
}

purrr::walk2(.x = species_names,
             .y = sci_names, 
             ~ create_child(species_name = .x, scientific_name = .y))