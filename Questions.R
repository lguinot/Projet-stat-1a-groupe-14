#Extraction des questions 
sous_titres <- data.frame(
  colonne = names(PISA_FR),
  sous_titre = sapply(PISA_FR, function(x) {
    lbl <- attr(x, "label", exact = TRUE)
    if (is.null(lbl)) NA_character_ else as.character(lbl)
  }),
  stringsAsFactors = FALSE
)