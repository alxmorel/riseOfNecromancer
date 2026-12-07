# Système de combat

## Statut
Les principes ci-dessous sont validés. Les valeurs numériques, seuils et formules non décidés doivent rester configurables et sont listés dans `DECISIONS.md`.

## Structure générale
- Le combat est un affrontement en temps réel fondé sur le timing et l'exécution de séquences.
- Le joueur ne se déplace pas pendant le combat.
- Le joueur dispose de quatre sorts/compétences équipés avant le combat.
- Les combats se terminent lorsque tous les ennemis sont vaincus (victoire) ou lorsque les PV du joueur atteignent zéro (défaite).

## Exécution des sorts
- Chaque sort utilise une séquence de touches à saisir dans un ordre défini.
- Chaque étape affiche une touche et un indicateur qui se déplace vers une zone cible.
- Le joueur doit appuyer lorsque l'indicateur traverse la zone cible.
- Le nombre d'étapes, les intervalles, la vitesse de l'indicateur et la taille/position de la zone cible peuvent varier selon le sort.
- Une étape ratée dégrade sa contribution, mais n'annule pas automatiquement tout le sort.
- La qualité d'exécution de chaque étape contribue à l'efficacité finale du sort.
- Une interruption par une attaque ennemie réinitialise la séquence en cours.
- Toute réaction défensive (parade ou esquive), même réussie, interrompt et réinitialise la séquence de sort en cours.
- Le coût en mana est payé au lancement ; il n'est pas remboursé si le sort est interrompu.

### Qualité et efficacité
Les résultats d'une étape sont catégorisés : **Perfect**, **Successful**, **Missed**.
La puissance finale dépend de la qualité obtenue sur l'ensemble des étapes. Une formule pondérée a été proposée :

`E = somme(poids_i × qualité_i) / somme(poids_i)`

Cette formule est une piste de modélisation, pas une formule numérique définitivement approuvée. Les poids, coefficients et seuils doivent être définis avant équilibrage.

## Défense
Deux réactions distinctes sont disponibles via des touches dédiées, indépendantes des quatre emplacements de sorts.

### Parade
- Une parade réussie bloque l'attaque.
- Elle étourdit brièvement l'ennemi.
- Elle remplit une jauge d'attaque spéciale.
- Toute parade interrompt la séquence de sort en cours, même si elle réussit.

### Esquive
- Une esquive réussie évite les dégâts.
- Elle n'étourdit pas l'ennemi et ne remplit pas la jauge spéciale.
- Toute esquive interrompt la séquence de sort en cours, même si elle réussit.

### Attaques imposant une réaction
- Certaines attaques exigent une parade ; d'autres exigent une esquive.
- Utiliser la mauvaise réaction entraîne les dégâts normaux de l'attaque, sans pénalité supplémentaire définie.
- Toutes les attaques doivent être évitables afin de permettre une exécution sans subir de dégâts (*No Hit*).

## Attaques ennemies et fenêtres de lancement
- Les ennemis ont des patterns et des timings qui leur sont propres.
- Une attaque expose des informations telles que son délai d'annonce, sa fenêtre de réaction, la défense requise, ses dégâts et ses indices visuels/sonores.
- Les patterns ne doivent pas nécessairement suivre un ordre strict et répétitif ; la logique exacte de sélection reste à définir.
- Après une attaque, l'ennemi connaît une période de récupération pendant laquelle le joueur peut lancer ses sorts.
- La vitesse du joueur n'accélère pas les séquences ni les animations de sorts. Elle augmente uniquement le temps disponible entre les attaques ennemies.
- Un joueur plus rapide que l'ennemi bénéficie donc de fenêtres de lancement plus longues.
- La formule reliant les vitesses à la récupération reste à définir.
- La vitesse ne doit pas modifier directement les fenêtres de timing de parade/esquive sans décision explicite.

## Jauge d'attaque spéciale
- Les parades réussies alimentent la jauge.
- Une jauge pleine permet une attaque spéciale.
- Le joueur peut stocker au maximum trois charges complètes.
- La quantité gagnée par parade et les règles de dépense exactes restent à définir.

## Mana, PV et consommables
- Chaque sort consomme du mana.
- Le mana se régénère automatiquement pendant le combat.
- Le mana maximal est fixe et n'augmente pas avec les niveaux.
- Chaque sort possède son propre temps de recharge.
- Un sort ne peut pas être lancé si le mana disponible est insuffisant.
- Les PV ne se régénèrent pas passivement pendant le combat.
- Les soins proviennent de sorts de soin et de potions.
- Les potions sont utilisables uniquement entre deux séquences de sort ; leur utilisation est instantanée, sans animation bloquante.
- Aucun cooldown ni limite de quantité par combat n'est actuellement prévu pour les potions. Le stock réel disponible dans l'inventaire reste naturellement une contrainte à définir.
- Les potions peuvent être achetées, fabriquées en alchimie ou obtenues en récompense.

## Fin du combat
- Victoire : tous les ennemis sont vaincus.
- Défaite : les PV du joueur atteignent zéro.
- Après une défaite, retour au dernier point de sauvegarde, sans pénalité de progression définie ; le joueur peut retenter le combat.
- Les récompenses de victoire peuvent inclure XP, butin, équipement, ressources et monnaie.
- Le comportement des consommables après une défaite n'est pas encore décidé.
