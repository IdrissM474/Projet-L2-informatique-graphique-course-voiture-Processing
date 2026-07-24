# 🏎️ Jeu de Course 3D (Processing)

Projet réalisé en Java avec le framework **Processing 3D** dans le cadre du module *Informatique Graphique (IGSD)* à l'Université Paris-Saclay.

![Rendu du projet](Diagramme_des_classes.jpg) <!-- Remplace par une capture/GIF du jeu si tu en as une -->

## 📌 Présentation
Développement d'un jeu de simulation de course à la première personne intégrant un environnement 3D texturé, la génération dynamique d'un circuit en courbes de Bézier avec relief, la gestion des collisions/déplacements, une mini-map et des shaders GLSL pour un mode nuit.

## 🛠️ Fonctionnalités & Aspects Techniques

* **Environnement 3D (Cubemap) :** Création d'un cube texturé pour former un horizon continu à 360° et gestion d'un sol raccordé sous le circuit (`PShape`, `QUADS`).
* **Circuit procédural 3D :**
  * Modélisation à l'aide de courbes de Bézier 3D (`bezierPoint`, `bezierTangent`) permettant des montées et descentes lisses.
  * Génération dynamique de la texture de route pixel par pixel (`loadPixels`) avec vibreurs alternés (rouge/blanc) et marquage au sol.
* **Physique & Déplacement des véhicules :**
  * Calcul de l'orientation de la voiture selon la tangente et l'inclinaison de la pente (`atan2`, Pythagore).
  * Gestion d'un véhicule joueur contrôlé au clavier et d'un véhicule autonome à vitesse constante.
* **Caméra dynamique :** Caméra à la 3ème personne adaptée en temps réel selon l'angle de pente du véhicule.
* **Mini-map 2D :** Affichage d'une vue du ciel en haut à gauche de l'écran avec transposition des coordonnées 3D vers un repère 2D (`map`).
* **Shaders GLSL (Mode Nuit) :**
  * Implémentation de Vertex et Fragment Shaders (`.glsl`).
  * Réduction de l'intensité lumineuse globale et modélisation de phares orientés (*spotlights*) avec produit scalaire (`dot`).

## 🎮 Commandes
* **Flèches / Z, S, Q, D :** Accélérer, freiner et changer de file.
* **Touche N :** Activer / Désactiver le mode Nuit (Shaders).

## 🛠️ Technologies utilisées
* **Langage :** Java / Processing 3D
* **Shaders :** GLSL (OpenGL Shading Language)
