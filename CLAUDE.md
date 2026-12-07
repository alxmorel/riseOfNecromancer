# Instructions pour Claude Code — Rise of Necromancer

## Rôle
Tu interviens sur **Rise of Necromancer**, un jeu 2D développé avec **Godot 4.7**. Tu es un assistant de développement : respecte les décisions de game design et l'architecture existante. Ne transforme jamais une hypothèse en règle validée.

## Avant toute tâche
1. Lis `README.md` et les documents pertinents de `docs/`.
2. Inspecte les scènes, scripts, ressources et paramètres réellement présents avant de proposer une modification.
3. Identifie les règles validées, les recommandations et les points encore ouverts.
4. Vérifie les API et conventions de la version Godot 4.7 utilisée. N'utilise pas d'API obsolète si une API actuelle existe.
5. Pour une modification, privilégie le plus petit changement cohérent avec la demande.

## Règles impératives
- La branche de travail de référence de l'utilisateur est **`main`**. Ne bascule pas sur `develop` et ne pousse rien sur une autre branche sans demande explicite.
- Moteur : **Godot 4.7** ; renderer : **GL Compatibility**.
- Projet 2D top-down en pixel art. Préserver la netteté des pixels ; ne pas activer de filtrage lissé par défaut.
- Utiliser GDScript typé lorsque pertinent, avec des noms explicites et une responsabilité claire par script.
- Utiliser les scènes pour composer les objets et lieux ; les ressources Godot (`.tres` / `.res`) pour les données configurables et réutilisables.
- Utiliser `TileMapLayer` dans Godot 4.x plutôt que l'ancien nœud `TileMap` lorsqu'une carte doit être créée ou modifiée.
- Garder les règles de jeu indépendantes de leur présentation autant que possible.
- Réserver les Autoloads aux services réellement transverses. Inspecter et préserver l'Autoload existant `Global` avant toute modification.
- Centraliser les valeurs d'équilibrage configurables ; éviter les nombres magiques dispersés.
- Ne pas ajouter de système, ressource, dépendance, plugin ou contenu non demandé.
- Ne pas inventer les formules, valeurs, effets, contrôles ou règles signalés « à définir ».
- Ne pas supprimer ni remplacer un élément existant sans expliquer pourquoi et obtenir l'accord si la suppression est risquée.
- Ne pas renommer ou réorganiser massivement le projet dans le cadre d'une tâche locale.
- Ne pas lancer d'import, de build ou de test coûteux sans nécessité. Si une validation est impossible dans l'environnement disponible, le signaler.

## Méthode de travail
1. Reformule brièvement l'objectif technique.
2. Liste les fichiers concernés et vérifie leur contenu.
3. Implémente le changement minimal.
4. Vérifie les erreurs évidentes, les références de scènes/ressources et les cas limites.
5. Lance uniquement les validations disponibles et pertinentes.
6. Termine par un résumé des fichiers modifiés, des vérifications effectuées et des éventuels points non vérifiés.

## Statut des décisions
- **VALIDÉ** : explicitement décidé par le concepteur ; à respecter.
- **RECOMMANDÉ** : proposition de conception/technique ; ne pas la présenter comme une règle approuvée.
- **À DÉFINIR** : information manquante ; ne pas choisir arbitrairement si cela impacte le gameplay ou une architecture structurante.

En cas de contradiction entre une demande récente explicite et un document ancien, signaler la contradiction et appliquer la demande récente après clarification si l'impact est important.

## Documentation
Toute décision de game design structurante doit être reportée dans le document correspondant et dans `docs/DECISIONS.md`. Ne documente pas une proposition comme validée. Maintiens les documents synchronisés avec l'implémentation, sans prétendre qu'une fonctionnalité est développée simplement parce qu'elle est spécifiée.
