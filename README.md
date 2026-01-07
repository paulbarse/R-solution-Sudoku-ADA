# Résolveur de Sudoku en Ada

Ce projet est une implémentation d'un résolveur de grilles de Sudoku écrit en langage **Ada**. Il a été développé dans le cadre d'un projet universitaire de première année.

Le programme permet de charger des grilles depuis des fichiers texte, de vérifier la validité des chiffres et de résoudre la grille en utilisant un algorithme de retour sur trace (backtracking).

## 📂 Structure du Projet

L'arborescence du projet est la suivante :

* **`src/`** : Contient le code source principal.
    * **`resolution/`** : Logique de résolution et de chargement des grilles (ex: `resolutions.adb`, `remplirGrille.adb`).
    * **`tad/`** : Types Abstraits de Données (Coordonnées, Ensembles, Grille, Piles, etc.).
* **`tests/`** : Programmes de tests unitaires et point d'entrée principal.
* **`grilles/`** : Fichiers texte contenant les grilles de Sudoku à résoudre.
* **`obj/`** : Répertoire de destination pour les fichiers compilés (généré automatiquement).
* **`sudoku.gpr`** : Fichier projet GNAT définissant la configuration de compilation.

## 🚀 Fonctionnalités

1.  **Chargement de Grilles** : Lecture de fichiers texte depuis le dossier `grilles/` pour initialiser la structure de données.
2.  **Validation des règles** : Vérification de la validité d'un placement (unicité sur la ligne, la colonne et le carré) via la fonction `estChiffreValable`.
3.  **Résolution** : Utilisation d'une approche par **backtracking** avec une pile pour explorer les solutions et revenir en arrière en cas d'impasse.

## 🛠️ Prérequis

Pour compiler et exécuter ce projet, vous avez besoin de :

* Un compilateur Ada (comme **GNAT**).
* L'outil de construction **GPRbuild**.

## 💻 Installation et Compilation

Le projet utilise un fichier `.gpr` pour faciliter la compilation.

1.  Ouvrez un terminal à la racine du projet.
2.  Compilez le projet avec la commande suivante :

```bash
gprbuild -P sudoku.gpr