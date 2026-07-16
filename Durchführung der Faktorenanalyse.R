# 2_Durchführung der Faktorenanalyse 
# Autor: Vakhtang Kalinin
# Datum: 14.07.2026


# Installieren bzw. Laden der benötigten Pakete

#install.packages("psych")
#install.packages("openxlsx")
#install.packages("expss")
#install.packages("maditr")
#install.packages("xtable")
#install.packages("ggplot2")
#install.packages("dplyr")
#install.packages("GPArotation")
#install.packages("nFactors")
#install.packages("haven")


library(psych)
library(openxlsx)
library(expss)
library(maditr)
library(xtable)
library(ggplot2)
library(dplyr)
library(GPArotation)
library(nFactors)
library(haven)


# Datensatz einlesen

Dataset_02 <- read_sav("Dataset_02.sav")
View(Dataset_02)

data <- Dataset_02

# temset mit den 16 Werteitems + NAs ausschließen

vars <- data %>%
  select(V01:V16) %>%
  na.omit()

----------------
# Bestimmung der Faktorenanzahl
# Hauptkriterien: Parallelanalyse und MAP-Test
# Ergänzend: Screeplot (visuelle Beurteilung) und Kaiser-Kriterium


# Parallelanalyse (inkl. Screeplot)
  
pa <- fa.parallel(vars, fm = "pa", fa = "fa", n.iter = 100)

# Eigenwerte für das Kaiser-Kriterium (Eigenwerte > 1)

ev <- eigen(cor(vars))
ev$values

# MAP-Test (Velicer's Minimum Average Partial)

map <- nfactors(vars, n = 6, rotate = "varimax", fm = "pa")
map


# Ergebnis: Parallelanalyse und Kaiser-Guttman-Kriterium sprechen für 4 Faktoren, der Screeplot (Elbow-Kriterium) 
# für 3 Faktoren, der MAP-Test für 2 Faktoren. Die Faktorenzahl  wird daher inhaltlich entschieden: Im Folgenden 
# werden die 2-, 3- und 4-Faktorenlösung verglichen (Einfachstruktur, Faktorbesetzung, Interpretierbarkeit).
# Extraktion: Hauptachsenanalyse (PAF), da robust gegenüber den zuvor festgestellten Verletzungen der Normalverteilung.

----------------

# Vergleich der 2-, 3- und 4-Faktoren-Lösung
# Extraktion: Hauptachsenanalyse (PAF), Rotation: zunächst oblique (Oblimin),
# da korrelierte Wertedimensionen theoretisch zu erwarten sind.
# Entscheidung über finale Rotation anhand der Faktorkorrelationen (Phi).
  
# Nur falls Phi durchweg niedrig (|r| < .2): könnte man noch Varimax-Lösung rechnen
# fa_v_4 <- fa(vars, nfactors = 4, rotate = "varimax", fm = "pa")
  
fa_o_2 <- fa(vars, nfactors = 2, rotate = "oblimin", fm = "pa")
print(fa_o_2$loadings, cutoff = 0.3)
fa_o_2$communality
fa_o_2$Phi

fa_o_3 <- fa(vars, nfactors = 3, rotate = "oblimin", fm = "pa")
print(fa_o_3$loadings, cutoff = 0.3)
fa_o_3$communality
fa_o_3$Phi

fa_o_4 <- fa(vars, nfactors = 4, rotate = "oblimin", fm = "pa")
print(fa_o_4$loadings, cutoff = 0.3)
fa_o_4$communality
fa_o_4$Phi


# Rotationsentscheidung: Die Phi-Matrix zeigt Faktorkorrelationen (PA1-PA3: r = .45). 
# Eine orthogonale Rotation (Varimax) würde die Faktoren auf Unabhaengigkeit zwingen 
# und die Ladungsstruktur verzerren. -> Die oblique Lösung (Oblimin) wird beibehalten, 
# Varimax entfällt.



# Excel-Export der Faktorlösungen (2, 3, 4 Faktoren) zur Vergleichbarkeit 

# Extraktion: Hauptachsenanalyse (PAF), Rotation: Oblimin  


# Funktion: Ladungen (< .30 ausgeblendet), Kommunalitaeten, Varianzanteile

make_output <- function(fa_obj, nvars) {
  
  load <- as.data.frame(unclass(fa_obj$loadings))
  load[abs(load) < 0.3] <- NA
  
  output <- data.frame(
    load,
    Kommunalitaet = fa_obj$communality
  )
  
  ss <- colSums(unclass(fa_obj$loadings)^2)
  
  summary <- data.frame(
    rbind(
      SS_loadings    = c(ss, NA),
      Proportion_Var = c(ss / nvars, NA),
      Cumulative_Var = c(cumsum(ss / nvars), NA)
    )
  )
  colnames(summary) <- colnames(output)
  
  rbind(output, summary)
}

# Modelle: PAF mit Oblimin-Rotation

fa_o_2 <- fa(vars, nfactors = 2, rotate = "oblimin", fm = "pa")
fa_o_3 <- fa(vars, nfactors = 3, rotate = "oblimin", fm = "pa")
fa_o_4 <- fa(vars, nfactors = 4, rotate = "oblimin", fm = "pa")

nvars <- ncol(vars)

out_fa_o_2 <- make_output(fa_o_2, nvars)
out_fa_o_3 <- make_output(fa_o_3, nvars)
out_fa_o_4 <- make_output(fa_o_4, nvars)


# Excel erstellen: je Loesung Ladungsmatrix + Phi-Matrix

wb <- createWorkbook()
addWorksheet(wb, "PAF_Oblimin")

row_start <- 1

add_block <- function(name, df) {
  writeData(wb, "PAF_Oblimin", name, startRow = row_start, startCol = 1)
  writeData(wb, "PAF_Oblimin", df, startRow = row_start + 1, rowNames = TRUE)
  row_start <<- row_start + nrow(df) + 4
}

add_block("PAF_Oblimin_2 Ladungen", out_fa_o_2)
add_block("PAF_Oblimin_2 Phi",      as.data.frame(fa_o_2$Phi))

add_block("PAF_Oblimin_3 Ladungen", out_fa_o_3)
add_block("PAF_Oblimin_3 Phi",      as.data.frame(fa_o_3$Phi))

add_block("PAF_Oblimin_4 Ladungen", out_fa_o_4)
add_block("PAF_Oblimin_4 Phi",      as.data.frame(fa_o_4$Phi))

saveWorkbook(wb, "faktorenanalysen_paf_oblimin_2_3_4.xlsx", overwrite = TRUE)


----------------

# Robustheitscheck: 3-Faktoren-Loesung ohne das doppelladende Item V13 #
# Extraktion: Hauptachsenanalyse (PAF), Rotation: Oblimin #


# Item V13 ausschliessen

vars_ohne_v13 <- vars %>% select(-V13)

# 3-Faktoren-Loesung rechnen

fa_o_3_check <- fa(vars_ohne_v13, nfactors = 3, rotate = "oblimin", fm = "pa")

# Kontrolle in der Konsole

print(fa_o_3_check$loadings, cutoff = 0.3)
fa_o_3_check$Phi

# Output-Tabelle bauen (make_output muss aus dem Export-Skript geladen sein)

nvars_check <- ncol(vars_ohne_v13)  
out_check   <- make_output(fa_o_3_check, nvars_check)

# Excel erstellen

wb <- createWorkbook()
addWorksheet(wb, "Robustheitscheck")

row_start <- 1

add_block <- function(name, df) {
  writeData(wb, "Robustheitscheck", name, startRow = row_start, startCol = 1)
  writeData(wb, "Robustheitscheck", df, startRow = row_start + 1, rowNames = TRUE)
  row_start <<- row_start + nrow(df) + 4
}

add_block("PAF_Oblimin_3 ohne V13 - Ladungen", out_check)
add_block("PAF_Oblimin_3 ohne V13 - Phi",      as.data.frame(fa_o_3_check$Phi))

saveWorkbook(wb, "robustheitscheck_3F_ohne_V13.xlsx", overwrite = TRUE)
