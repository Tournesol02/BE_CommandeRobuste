Ce dépôt contient un template pour rédiger un rapport de stage de Spécialité ou d'Ingénieur en Latex aux couleurs de l'INSA.

## Dépendances

- `make`
- `pdflatex`
- `biber` (pour la bibliographie)
- `inkscape` (optionnel, si vous voulez inclure des images en SVG)
- `plantuml` (optionnel, si vous inclure des diagrammes UML, dans un dossier `uml`)

## Organisation des fichiers

- `charte_graphique_INSA` : pour avoir un rapport avec le style INSA, vous n'avez rien à modifier normalement
- `images` : pour stocker les images de votre rapport
- `rapport.bib` : pour stocker les références bibliographiques de votre rapport
- `rapport.tex` : fichier principal du rapport, contient la page de garde et la structure du rapport, qui est réparti dans les fichiers suivants :
  - `remerciements.tex` : pour les remerciements
  - `lexique.tex` : pour expliciter les termes utilisés dans le rapport
  - `introduction.tex` : pour quelques lignes d'introduction
  - `presentation_entreprise.tex` : pour présenter l'entreprise...
  - `sujet_stage.tex` : pour présenter le sujet du stage
  - `part_1.tex`, `part_2.tex`, `part_3.tex` : développement du rapport, à vous d'organiser vos parties et d'ajouter les fichiers en plus dans `rapport.tex`
  - `conclusion.tex` : pour la conclusion du rapport
  - `annexes.tex`, `annexe_2.tex` : pour les annexes
  - `resume.tex` : pour la page de résumé en français et en anglais au dos du rapport

## Comment obtenir le rapport en PDF

Installez les outils nécessaires listés au début du README.md puis exécutez `make`.

Pour repartir d'un dépôt propre, vous pouvez exécuter `make clean` pour supprimer les fichiers générés.