# Architecture technique — Godot

## État technique connu
- Godot 4.7.
- Renderer configuré sur GL Compatibility.
- Affichage : résolution interne 640×360, stretch `viewport`, mise à l'échelle entière, filtrage nearest par défaut (fenêtre de développement 1280×720).
- Tests : gdUnit4 dans `addons/gdUnit4`, suites dans `res://tests`.
- Jeu 2D top-down en pixel art.
- Le fichier `project.godot` de la branche `main` contient déjà une scène principale référencée par UID, un Autoload `Global`, des paramètres de stretch et quelques actions d'input. Toujours inspecter les fichiers réels avant modification.
- Le code présent provient d'un prototype antérieur à cette documentation (composants dans `components/`, scripts à côté des scènes dans `scenes/`, objets d'inventaire dans `Ressources/`). Sa partie invocations a été archivée (tag `archive/prototype-invocations`). Le reste (déplacement, PV, énergie nécromantique, inventaire, portails, ennemi gobelin, cartes) est conservé en attente de réalignement sur le périmètre validé.
- Cette documentation propose une architecture cible ; elle ne décrit pas nécessairement le code déjà présent.

## Principes
- Préférer une architecture simple, lisible et modulaire à une architecture générique prématurée.
- Séparer les données, les règles de gameplay et leur présentation.
- Les scènes représentent les objets/écrans/lieux composables.
- Les ressources Godot (`.tres`) représentent les définitions de données éditables et réutilisables : sorts, ennemis, équipements, attaques, récompenses et paramètres.
- Les nœuds exécutent le comportement ; éviter de stocker l'état métier uniquement dans des éléments d'interface.
- Les signaux servent à communiquer entre composants sans couplage excessif.
- Les Autoloads sont réservés aux services globaux réellement nécessaires (par exemple gestion de scènes, sauvegarde ou état global), après analyse de l'existant.

## Organisation cible indicative
Ne pas créer tous ces dossiers à vide ; les ajouter au fur et à mesure des besoins réels.

```text
res://
  assets/
    characters/
    environments/
    ui/
    audio/
    effects/
  scenes/
    academy/
    combat/
    characters/
    ui/
  scripts/
    core/
    combat/
    progression/
    inventory/
    academy/
  resources/
    spells/
    enemies/
    equipment/
    progression/
  docs/
  tests/
```

## GDScript
- Utiliser GDScript typé pour les variables, paramètres et retours lorsque cela améliore la sûreté et la lisibilité.
- Respecter les conventions Godot et le style déjà utilisé dans le dépôt.
- Éviter les scripts monolithiques ; viser une responsabilité cohérente par script.
- Éviter les dépendances circulaires entre scènes et scripts.
- Ne pas multiplier les classes globales `class_name` sans nécessité.
- Utiliser les signaux pour notifier des événements de gameplay et d'interface.
- Ne pas confondre données de définition (ressource de sort) et état d'une instance de sort en cours de combat.

## Cartes et pixel art
- Utiliser `TileMapLayer` pour les couches de tuiles dans Godot 4.x.
- Garder les collisions et couches de décor organisées et documentées.
- Le filtrage nearest est le réglage par défaut du projet ; ne pas le surcharger en linéaire sur les textures pixel art.
- Résolution interne 640×360 avec mise à l'échelle entière (×2 en 720p, ×3 en 1080p, ×4 en 1440p, ×6 en 4K). Concevoir l'interface en pixels de cette résolution.
- Garder un zoom caméra entier pour éviter le scintillement des pixels.
- Tester l'affichage sur plusieurs tailles de fenêtre pour éviter le flou et les déformations.
- Taille de tuile de référence : 16 px. Les tilesets 32 px existants sont tolérés (multiples 2×2). Privilégier des images de décor dont les dimensions sont des multiples de 16 px (plusieurs images actuelles font 612×612, ce qui laisse une colonne partielle inutilisable).
- Texte : uniquement la police pixel art du thème projet (Pixelify Sans, sans anticrénelage). Tailles autorisées : multiples de 11 px (11 courant, 22 titres). Ne pas ajouter de police vectorielle ni de surcharge de taille hors de ces multiples.

## Données de gameplay
Créer des ressources typées pour les définitions relativement stables et éditables (sorts, équipements, ennemis, patterns). Garder les données de sauvegarde séparées des ressources de définition. Les formules d'équilibrage doivent être centralisées/configurables et testables.

## Sauvegarde
Le système doit être conçu pour sérialiser l'état du joueur et du monde sans sauvegarder directement des références de nœuds de scène. Utiliser des identifiants stables pour les contenus et une version de schéma pour permettre les évolutions. Le format, les emplacements de sauvegarde, les sauvegardes automatiques et le comportement de retour après défaite restent à spécifier.

## Tests et validation
- Framework : gdUnit4. Les suites héritent de `GdUnitTestSuite` et se placent dans `res://tests`, en miroir de l'arborescence testée.
- Exécution en ligne de commande (sans interface) :
  `<godot> --headless --path . -s -d res://addons/gdUnit4/bin/GdUnitCmdTool.gd -a res://tests --ignoreHeadlessMode`
  Les rapports sont générés dans `reports/` (ignoré par git).
- En mode headless, les `InputEvent` ne sont pas transmis : les tests d'entrées/timing doivent tourner avec une fenêtre.
- Tester les fonctions de calcul indépendamment de l'interface quand c'est possible.
- Ajouter des tests aux formules de dégâts, timing, budgets d'équipement et progression lorsqu'elles seront définies.
- Vérifier les scènes et ressources après renommage/déplacement.
- Ne pas annoncer une validation en jeu si seul un contrôle statique du code a été effectué.
