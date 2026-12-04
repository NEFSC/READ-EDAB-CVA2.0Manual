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
  "Bluefin tuna",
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
  "Red drum",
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
#  'Mya arenaria',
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

abbrvs <- c(
  "lobster",
  "cod",
  "croaker",
  "halibut",
  "herring",
  "mackerel",
  "menhaden",
  "scallop",
  "surfclam",
  "wolffish",
  "bsb",
  "bc",
  "bft",
  "blue",
  "blueline",
  "butter",
  "chub",
  "cobia",
  "eoyster",
  "golden",
  "haddock",
  "longfin",
  "Monkfish",
  "nquahog",
  "pout",
  "oquahog",
  "pollock",
  "red",
  "Scup",
  "shortfin",
  "smoothdog",
 # "softshell",
  "spanmack",
  "spinydog",
  "sbass",
  "summerfl",
  "tautog",
  "whitehake",
  "windowpane",
  "winterfl",
  "witchfl",
  "yellowtail"
)

create_child <- function(species_name, sci_name, abb,
                         ns,
                         feed,
                         hab,
                         sources,
                         feeding_vars,
                         habitat_vars,
                         model_aucs) {
  filename <- here::here("chapters", 'sdm', paste0(species_name, ".qmd"))
  file.create(filename)
  
  # knit_expand accepts both variables as parameters
  content <- knitr::knit_expand(
    file = "sdm_chapter_template.qmd",
    
    # Plain text placeholders (used in markdown prose)
    species    = species_name,
    scientific_name = sci_name,
    abb = abb,
    n_pres     = ns[1],
    n_abs      = ns[2],
    feed_guild = feed,
    hab_guild  = hab,
    
    # Vectors for bullet lists and tables
    sTab       = deparse1(sources),
    fTab  = deparse1(feeding_vars),
    hTab  = deparse1(habitat_vars),
    mTab       = deparse1(model_aucs)
  )
  
  # writeLines automatically creates/overwrites the file
  writeLines(text = content, con = filename)
}

for (i in 1:length(species_names)) {
  # Extract the current row as a list
  spp <- species_names[i]
  
  #match to metrics
  mrow <- metrics[which(metrics$Common.Name == spp), ]
  
  ##get list of variables from guilds
  fList <- feeding[, which(names(feeding) == mrow$Feeding.Guild)]
  fTab <- varDF[varDF$Short.Name %in% fList, ]
  hList <- habitat[, which(names(habitat) == mrow$Habitat.Guild)]
  hTab <- varDF[varDF$Short.Name %in% hList, ]
  #fhTab <- c(fTab, hTab)
  
  #match to sources
  srow <- sources[which(sources$Common.Name == spp), ] #isolate T/F in appropriate row
  srow <- unlist(as.vector(srow[-1]))
  snames <- colnames(sources)[-1][srow] #isolate column names
  sTab <- sourceDF[sourceDF$Short.Name %in% snames, 1] #should be full names of sources
  
  #pull raw weights instead of weights figure
  mm <- mrow[, grepl('.WT', colnames(metrics))]
  mm <- round(mm, digits = 3)
  mm <- replace(mm, is.na(mm), "Model Did\nNot Converge")
  names(mm) <- gsub('.WT', '', names(mm))
  
  create_child(species_name = spp, sci_name = sci_names[i], abb = abbrvs[i],
                           ns = c(mrow$N.PRESENCE, mrow$N.ABSENCE),
                           feed = mrow$Feeding.Guild,
                           hab = mrow$Habitat.Guild,
                           sources = sTab,
                           feeding_vars = fTab,
                           habitat_vars = hTab,
                           model_aucs = mm)
}
