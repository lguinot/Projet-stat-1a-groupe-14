# ==============================================================================
# Analyse PISA_FR : Origine socio-économique et culturelle vs réussite scolaire
# ==============================================================================
# Prérequis :
#   install.packages(c("dplyr", "haven", "stringr", "intsvy"))
#   Note : Les noms exacts des colonnes (ex. ST259Q01JA, PV1MATH..PV10MATH,
#   ST351Q01JA, etc.) peuvent varier selon le cycle PISA (ex. PISA 2022).
# ==============================================================================

library(dplyr)
library(haven)
library(stringr)
library(intsvy)

# ------------------------------------------------------------------------------
# 1. Chargement et extraction des données françaises (PISA_FR)
# ------------------------------------------------------------------------------
# Remplacer le chemin par votre fichier SPSS/SAS/CSV (ex. questionnaire élève)
pisa_path <- "data/CY8_MS_CMB_STU_QQQ.sav"
pisa_raw  <- read_sav(pisa_path)

# Extraction de la France (code pays OCDE : FRA ; vérifier CNT / CNTRYID)
pisa_fr <- pisa_raw %>%
  filter(CNT == "FRA")

# Sauvegarde intermédiaire
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
write_rds(pisa_fr, "data/processed/PISA_FR.rds")

# ------------------------------------------------------------------------------
# 2. Sélection des variables par ordre de traitement prioritaire
# ------------------------------------------------------------------------------
prefixes_prioritaires <- c(
  "CNT", "CNTSCHID", "CNTSTUID",       # Identifiants
  "W_FSTUWT", "W_FSTURWT",             # Pondérations finales et répliques BRR
  "ST259",                             # Échelle sociale subjective (1 à 10)
  "PV1", "PV2", "PV3", "PV4", "PV5",   # Valeurs plausibles (1 à 5)
  "PV6", "PV7", "PV8", "PV9", "PV10",  # Valeurs plausibles (6 à 10)
  "ST250", "ST254",                    # Équipement informatique / maison
  "ST005", "ST007",                    # Niveau d'études / diplômes des parents
  "ST256",                             # Nombre de livres à la maison
  "ST297",                             # Cours particuliers
  "ST300",                             # Soutien / valorisation des études
  "ST324",                             # Pression familiale sur les études
  "ST019",                             # Pays de naissance (élève / parents)
  "ST251"                              # Moyen de transport vers l'école
)

prefixes_covid <- c("ST351", "ST352", "ST353")

cols_presentes <- names(pisa_fr)
vars_prioritaires <- cols_presentes[str_starts(cols_presentes, paste(prefixes_prioritaires, collapse = "|"))]
vars_covid        <- cols_presentes[str_starts(cols_presentes, paste(prefixes_covid, collapse = "|"))]

pisa_fr_sel <- pisa_fr %>%
  select(all_of(unique(c(vars_prioritaires, vars_covid))))

# ------------------------------------------------------------------------------
# 3. Nettoyage minimal (codes spéciaux / valeurs manquantes PISA)
# ------------------------------------------------------------------------------
# Selon les cycles, les codes >= 996 (ou négatifs) représentent souvent des
# manquants/non applicables : toujours vérifier le codebook du cycle.
st259_col <- names(pisa_fr_sel)[str_starts(names(pisa_fr_sel), "ST259")][1]

pisa_fr_clean <- pisa_fr_sel %>%
  mutate(
    across(
      where(is.numeric) & !matches("^PV[0-9]+") & !matches("^W_"),
      ~ ifelse(.x %in% c(996, 997, 998, 999, 9996, 9997, 9998, 9999), NA, .x)
    ),
    st259_num = if (!is.na(st259_col)) as.numeric(zap_labels(.data[[st259_col]])) else NA_real_,
    st259_cat = cut(
      st259_num,
      breaks = c(0, 3, 7, 10),
      labels = c("Bas (1-3)", "Moyen (4-7)", "Élevé (8-10)"),
      include.lowest = TRUE
    )
  )

# ------------------------------------------------------------------------------
# 4. Analyse avec valeurs plausibles (PV1 à PV10) et poids PISA
# ------------------------------------------------------------------------------
# Exemple sur les mathématiques (adapter le préfixe si besoin : MATH, READ, SCIE)
pv_math_cols <- paste0("PV", 1:10, "MATH")

if (all(pv_math_cols %in% names(pisa_fr_clean)) && !is.na(st259_col)) {
  # Moyenne de maths par tranche de ST259 (avec répliques BRR)
  res_moyennes <- pisa.mean.pv(
    pvlabel = "MATH",
    by      = "st259_cat",
    data    = as.data.frame(pisa_fr_clean)
  )
  print(res_moyennes)

  # Régression linéaire de PV1..PV10MATH sur ST259 (avec répliques BRR)
  res_reg <- pisa.reg.pv(
    pvlabel = "MATH",
    x       = "st259_num",
    data    = as.data.frame(pisa_fr_clean)
  )
  print(res_reg)
} else {
  message("Vérifier les noms exacts des colonnes PV*MATH et ST259 dans votre fichier.")
}

# ------------------------------------------------------------------------------
# 5. Extension Covid (ST351, ST352, ST353) : aperçu descriptif
# ------------------------------------------------------------------------------
if (length(vars_covid) > 0) {
  print(summary(pisa_fr_clean %>% select(all_of(vars_covid))))
}