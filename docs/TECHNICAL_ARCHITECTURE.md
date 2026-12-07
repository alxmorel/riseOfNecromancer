# Architecture technique — Godot

## État technique connu
- Godot 4.5.
- Renderer configuré sur GL Compatibility.
- Jeu 2D top-down en pixel art.
- Le fichier `project.godot` de la branche `main` contient déjà une scène principale référencée par UID, un Autoload `Global`, des paramètres de stretch et quelques actions d'input. Toujours inspecter les fichiers réels avant modification.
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
- Utiliser le filtrage nearest pour les textures pixel art.
- Choisir une résolution interne et une taille de tuile cohérentes avant de produire les assets définitifs.
- Tester l'affichage sur plusieurs tailles de fenêtre pour éviter le flou et les déformations.
- La résolution interne exacte, la taille des tilesets et la politique de mise à l'échelle restent à décider.

## Données de gameplay
Créer des ressources typées pour les définitions relativement stables et éditables (sorts, équipements, ennemis, patterns). Garder les données de sauvegarde séparées des ressources de définition. Les formules d'équilibrage doivent être centralisées/configurables et testables.

## Sauvegarde
Le système doit être conçu pour sérialiser l'état du joueur et du monde sans sauvegarder directement des références de nœuds de scène. Utiliser des identifiants stables pour les contenus et une version de schéma pour permettre les évolutions. Le format, les emplacements de sauvegarde, les sauvegardes automatiques et le comportement de retour après défaite restent à spécifier.

## Tests et validation
- Tester les fonctions de calcul indépendamment de l'interface quand c'est possible.
- Ajouter des tests aux formules de dégâts, timing, budgets d'équipement et progression lorsqu'elles seront définies.
- Vérifier les scènes et ressources après renommage/déplacement.
- Ne pas annoncer une validation en jeu si seul un contrôle statique du code a été effectué.
