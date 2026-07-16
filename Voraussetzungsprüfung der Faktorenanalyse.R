# 1_Voraussetzungsprüfung der Faktorenanalyse
# Autor: Vakhtang Kalinin
# Datum: 14.07.2026


# Installieren bzw. Laden der benötigten Pakete

#install.packages("psych")
#install.packages("openxlsx")
#install.packages("expss")
#install.packages("maditr")
#install.packages("xtable")
#install.packages("ggplot2")
#install.packages("haven")

library(psych)
library(openxlsx)
library(expss)
library(maditr)
library(xtable)
library(ggplot2)
library(dplyr)
library(haven)


# Schnelltabelle als Hilfsfunktion um den Output der Voraussetzungsprüfung in Excel einzufügen
# Hilfsfunktion: kopiert Ergebnisse in die Zwischenablage (nur Windows),von wo sie in die 
# Ergebnis-Excel eingefügt werden. Die aufbereiteten Outputs sind im Bericht (PDF) dokumentiert.

schnelleTabelle <- function(x) {
  write.table(x,
              sep = "\t",
              dec = ",",
              file = "clipboard-16384",
              row.names = FALSE,
              col.names = FALSE)
}

# Datensatz einlesen

data_Itemanalyse <- read_sav("Dataset_02.sav")


# Itemset nur mit den Items zur Faktorenanalyse + NAs ausschließen 

vars <- data_Itemanalyse %>%
  select(V01:V16) %>%
  na.omit()

# Erstellung einer Excel für die Itemanalyse. Damit werden vor der Faktorenanalyse
# wichtige Voraussetzungen geprüft. 

# Output-Ordner im Projektverzeichnis anlegen
dir.create("output", showWarnings = FALSE)
output_path <- "output/"

# Deskriptive Statistik als Excel speichern 
Exploration = describe(vars)
write.xlsx(Exploration, 
           paste0(output_path, "Voraussetzungsprüfung_FA.xlsx"))



# Variablenlabels in Zwischenablage (Diese werden in der Zwischenablage kopiert
# und anschließend in die Excel händisch eingefügt)
sapply(vars, var_lab) %>% schnelleTabelle()

----------------

# KMO-Werte (MSAi)
# Die Ergebnisse werden in die Zwischenablage kopiert und anschließend in die Excel eingefügt.

KMO_Werte = KMO (vars)
KMO_Werte$MSAi %>% schnelleTabelle ()

# Gesamt-KMO

KMO_Werte$MSA


----------------
  
#Shapiro-Test auf Normalverteilung.  

# Shapiro-Test pro Item
shapiro_results <- lapply(vars, shapiro.test)

# p-Werte extrahieren
pWerte <- sapply(shapiro_results, function(x) x$p.value)

# W-Werte extrahieren
WWerte <- sapply(shapiro_results, function(x) x$statistic)

# Die p-Werte und die W-Werte werden in die Zwischenablage kopiert
# und anschließend in die Excel eingefügt. 
pWerte %>% schnelleTabelle()
WWerte %>% schnelleTabelle()


----------------

# Korrelationsmatrix (Prüfung, ob genügend Variablen miteinander korrelieren)

cor(vars, use="complete.obs") %>% schnelleTabelle ()


----------------

# Inverse der Korrelationsmatrix (Prüfung, ob Variablen wirklich gemeinsam zusammenhängen)

Korrelationsmatrix <-cor (vars, use="complete.obs")
solve (Korrelationsmatrix) %>% schnelleTabelle ()

----------------

# Bartlett Test der Grundgesamtheit (Prüfung ob ausreichende Korrelationen
# zwischen den Variablen vorliegen)

cortest.bartlett(vars)

----------------
  

# Histogramme (Nochmal visuelle Prüfung der Variablen)

pdf(file = "Histograms.pdf", paper = "a4")

for (i in 1:ncol(vars)) {
  
  Grafik <- ggplot(vars, aes(x = vars[[i]])) +
    geom_histogram(bins = 20) +
    xlab(paste(names(vars)[i], var_lab(vars[[i]]), sep = " - "))
  
  print(Grafik)
}

dev.off()

