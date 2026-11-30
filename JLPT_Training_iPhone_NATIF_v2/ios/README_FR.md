# JLPT Training — iPhone natif · refonte v2

Application reconstruite en SwiftUI, avec une navigation iOS native et une interface conçue pour l'iPhone (iOS 16+). Ce n'est pas une WebView ni une transposition de l'interface Windows.

## Sections
- Accueil japonais illustré, navigation par onglets et sélection du niveau N5 à N1.
- Flashcards avec lecture en hiragana, réponse, navigation, filtres « à apprendre / à revoir / je connais » et mémorisation locale.
- Dictionnaire de vocabulaire complet N5 à N1, recherche par kanji, kana ou français et fiche individuelle.
- Kanji N5/N4 avec recherche et lectures converties en hiragana.
- Grammaire et conjugaisons : 41 fiches avec construction, explication et exemples.
- Connecteurs japonais et lectures classées par niveau, avec accès aux textes sources.
- Quiz de vocabulaire à choix multiples.
- Simulateur d'entraînement avec les quatre directions : japonais → français, français → japonais, kanji → kana et kana → kanji.
- Entraînement Godan / Ichidan avec explication des exceptions courantes.
- Tableau de progression par niveau. Les statuts des flashcards sont enregistrés sur l'appareil.

## Données intégrées
Les cinq fichiers JSON proviennent de la dernière archive Windows v4.3 fournie pour ce projet. L'application fonctionne hors ligne pour les exercices et les fiches. Les liens des lectures nécessitent une connexion internet. Les listes et exercices sont des supports pédagogiques non officiels et ne prétendent pas reproduire les sujets officiels du JLPT.

## Générer l'IPA depuis Windows
Xcode doit être exécuté sur macOS. Le dépôt contient `.github/workflows/build-ipa.yml` :
1. Crée un dépôt GitHub et envoie le contenu de ce dossier `ios` à la racine du dépôt.
2. Ouvre l'onglet **Actions** et autorise les workflows si GitHub le demande.
3. Lance **Build iPhone IPA** avec **Run workflow** ou pousse un commit sur `main`.
4. Télécharge l'artifact `Flashcards-JLPT-IPA` de l'exécution terminée.
5. Décompresse l'archive pour récupérer `Flashcards_JLPT_unsigned.ipa`, puis signe et installe-la avec ton outil de sideloading.

L'IPA de CI est non signé. Avec un compte Apple gratuit, une signature personnelle expire généralement après 7 jours et doit être renouvelée. La compilation finale et le test sur iPhone réel restent nécessaires avant de considérer la version comme validée.
