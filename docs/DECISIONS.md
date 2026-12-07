# Registre des décisions

Ce document distingue les décisions explicites des recommandations et des sujets ouverts. Une proposition de l'assistant ou une valeur d'exemple n'est pas automatiquement validée.

## Décisions validées

### Produit et direction
- Jeu 2D en vue top-down, pixel art.
- Le joueur est un apprenti nécromancien dans une académie.
- L'académie est le hub central et permanent de progression.
- Le combat est le cœur de l'expérience ; la vie à l'académie le prépare et l'enrichit.
- Les expéditions extérieures sont secondaires.
- Commencer avec un système de sorts ; ne pas intégrer les invocations/summons au périmètre initial sans nouvelle validation.

### Combat
- Le joueur ne se déplace pas pendant les combats.
- Quatre sorts équipés avant un combat.
- Les sorts utilisent des séquences de touches ordonnées avec timing.
- Un timing raté dégrade l'étape mais n'annule pas automatiquement tout le sort.
- Une attaque ennemie interrompant le joueur réinitialise la séquence.
- Toute parade ou esquive interrompt également la séquence, même réussie.
- La parade réussie bloque, étourdit brièvement l'ennemi et remplit la jauge spéciale.
- L'esquive réussie évite les dégâts, sans étourdissement ni gain de jauge.
- Certaines attaques exigent spécifiquement parade ou esquive ; une mauvaise réponse entraîne les dégâts normaux.
- Toutes les attaques doivent être évitables pour permettre un No Hit.
- La jauge pleine donne une attaque spéciale ; stockage maximal de trois charges.
- Pas de régénération passive des PV en combat.
- Mana régénéré automatiquement en combat ; maximum de mana fixe et indépendant du niveau.
- Potions instantanées entre les séquences de sorts, sans cooldown prévu et sans plafond d'utilisation par combat.

### Statistiques et progression
- Niveau 1 à 100.
- Les statistiques augmentent automatiquement à chaque niveau.
- Un point de compétence est gagné à chaque niveau.
- Au niveau 50, choix d'une spécialisation permanente.
- La spécialisation apporte des bonus de progression à ses statistiques favorisées à chaque niveau après le choix.
- Les quatre spécialisations : Nécromancien, Occultiste, Thanaturge, Arcaniste.
- Réinitialisation des points de compétence auprès d'un PNJ contre une ressource.

### Sorts
- Maîtrise propre à chaque sort, augmentant avec le nombre d'utilisations et la qualité d'exécution.
- Les timings parfaits doivent contribuer davantage.
- Des choix d'évolution sont proposés à des seuils de maîtrise.
- Les sorts peuvent être acquis par cours, exploration/secrets et progression scénaristique.
- Les armes ne restreignent pas les sorts accessibles.

### Équipement
- Huit emplacements : arme, tête, torse, jambes, pieds, deux anneaux, accessoire/amulette.
- Raretés : Commun, Rare, Épique, Légendaire.
- Exactement un effet/passif spécial par objet.
- Niveau et rareté figés à l'acquisition.
- Génération aléatoire sur un budget de puissance.
- À rareté identique, le budget maximal du niveau N doit être inférieur au budget minimal du niveau N+1.
- Modification d'effet prévue auprès d'un PNJ/lieu spécialisé contre ressources.

### Technique
- Godot 4.7 (validé le 2026-12-07 ; remplace la décision initiale Godot 4.5).
- Renderer GL Compatibility retenu.
- Branche de référence : `main`.

### Prototype existant
- Le prototype d'invocations (squelettes invoqués, fusion, formation de suivi) est archivé et retiré du projet actif (validé le 2026-12-07), conformément à l'exclusion des invocations du périmètre initial. Il reste consultable via le tag git local `archive/prototype-invocations`.

### Affichage (validé le 2026-12-07)
- Résolution interne 640×360.
- Mode d'étirement `viewport`, mise à l'échelle entière (`scale_mode = integer`), aspect `expand`.
- Filtrage des textures nearest par défaut au niveau du projet.
- Zoom caméra entier (1 par défaut).
- Taille de tuile de référence : 16 px. Les tilesets existants en 32 px (cour extérieure) restent compatibles comme multiples 2×2 ; les nouveaux TileSets et assets de décor utilisent la grille de 16 px.
- Police d'interface pixel art partout : Pixelify Sans (licence SIL OFL 1.1), sans anticrénelage, 11 px pour le texte courant et 22 px pour les titres, appliquée via le thème projet `res://assets/ui/main_theme.tres`.

### Tests (validé le 2026-12-07)
- Framework de tests : gdUnit4 (v6.2.3, compatible Godot 4.7), installé dans `addons/gdUnit4`. Tests dans `res://tests`.

## Recommandations techniques (non bloquantes)
- GDScript typé.
- Ressources Godot `.tres` pour les définitions de gameplay.
- `TileMapLayer` pour les cartes de tuiles.
- Architecture séparant données, règles de jeu et présentation.
- Ne créer les dossiers et systèmes que lorsqu'ils sont nécessaires.

## Points à définir
1. ~~Résolution interne, taille des tilesets et mise à l'échelle~~ : validées le 2026-12-07, voir « Affichage ».
2. Mapping final des contrôles clavier/manette.
3. Formules d'attaque, défense, dégâts, critiques et mitigation.
4. Valeur de la statistique Chance et formule de critique (chance critique, multiplicateur).
5. Progression automatique exacte des statistiques par niveau.
6. Bonus statistiques par spécialisation et statistiques favorisées pour chacune.
7. Arbres de compétences, coûts, rangs maximums et éventuels prérequis.
8. Formule d'efficacité d'un sort à partir des timings ; seuils Perfect/Successful/Missed.
9. Formule de gain de maîtrise des sorts et seuils d'évolution.
10. Coût en mana, régénération, cooldowns et valeurs des sorts.
11. Quantité de jauge gagnée par parade, dépense et fonctionnement détaillé de l'attaque spéciale.
12. Formule de vitesse et calcul des fenêtres de récupération ennemies.
13. Algorithme de sélection des patterns ennemis.
14. Consommables : stock, acquisition, et conservation ou non après une défaite.
15. Formules et pondérations du budget d'équipement, tables de génération et pools d'effets.
16. Coûts et limites de modification des effets d'équipement.
17. Ressources nécessaires et coûts des réinitialisations (compétences et évolutions de sorts).
18. Système de sauvegarde, fréquence, emplacements et point de retour après défaite.
19. Plan de l'académie, déblocages, calendrier, horaires, relations et activités détaillées.
20. Scénario, quêtes, personnages et structure des zones extérieures.

## Règle de mise à jour
Lorsqu'une décision est prise, déplacer le point correspondant vers « Décisions validées », préciser la date si connue et mettre à jour le document fonctionnel concerné. Ne jamais effacer l'historique d'une décision importante sans raison.
