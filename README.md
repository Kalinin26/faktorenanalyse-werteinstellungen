# Explorative Faktorenanalyse: Werteinstellungen Jugendlicher

Portfolio-Projekt: vollständige explorative Faktorenanalyse in R – von der
Eignungsprüfung über die Bestimmung der Faktorenzahl bis zur
Robustheitsprüfung der finalen Lösung.

## Fragestellung
Lassen sich 16 Items zu Werteinstellungen von Jugendlichen auf wenige
zugrunde liegende Wertedimensionen zurückführen?

## Daten
Lehrbeispiel-Datensatz der Methodenberatung der Universität Zürich
(n = 1506 Jugendliche, 16 Items, sechsstufige Likert-Skala).
Der Datensatz ist nicht Teil dieses Repositories und kann auf der Seite
der UZH-Methodenberatung heruntergeladen werden:
https://www.methodenberatung.uzh.ch/de/datenanalyse_spss/interdependenz/reduktion/faktor.html

## Methoden
- Eignungsprüfung: deskriptive Kennwerte (Schiefe, Kurtosis),
  Shapiro-Wilk-Tests, KMO/MSAi, Korrelationsmatrix, inverse
  Korrelationsmatrix, Bartlett-Test
- Bestimmung der Faktorenzahl: Parallelanalyse, MAP-Test, Screeplot,
  Kaiser-Guttman-Kriterium; systematischer Vergleich der 2-, 3- und
  4-Faktoren-Lösung
- Extraktion: Hauptachsenanalyse (PAF); Rotation: Oblimin
  (Entscheidung über die Phi-Matrix)
- Robustheitsprüfung der finalen Lösung ohne das doppelladende Item 13

## Zentrale Ergebnisse
Drei inhaltlich klar interpretierbare Faktoren (Sicherheit und Anpassung,
Offenheit für Wandel, Selbst-Stärkung), 32.6 % Varianzaufklärung.
Die Lösung erwies sich in der Robustheitsprüfung als stabil.

## Dateien
- `Voraussetzungsprüfung der Faktorenanalyse.R` – R-Skript zu den Voraussetzungen der Faktorenanalyse
- `Durchführung der Faktorenanalyse.R` – R-Skript zu der Durchführung der Faktorenanalyse
- `Voraussetzungsprüfung der Faktorenanalyse.pdf` - Ergebnisbericht zu den Voraussetzungen der Faktorenanalyse als pdf
- `Durchführung Faktorenanalyse.pdf` - Ergebnisbericht zu der Durchführung der Faktorenanalyse als pdf
- `output/` – Excel-Exporte der Faktorlösungen und weitere Ergebnisdateien
- `faktorenanalysen_paf_oblimin_2_3_4.xlxs` – Ergebnisse der Faktorenanalyse in Excel
- `Voraussetzungsprüfung FA.xlxs` – Ergebnisse der Voraussetzungsprüfung in Excel
- `robustheitscheck_3F_ohne_V13^.xlxs` – Ergebnisse des Robustheitschecks ohne Item 13 in Excel
- `Histograms.pdf` – Histograme der Voraussetzungsprüfung als pdf

## Hinweis zur Reproduktion
Zum Ausführen des Skripts den Datensatz (`Dataset_02.sav`) von der oben
verlinkten UZH-Seite herunterladen und in den Projektordner legen.
