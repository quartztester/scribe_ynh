Scribe est une interface alternative légère pour les articles
[Medium](https://medium.com). À la place de l'interface de Medium, lourde en
pistage, l'article est affiché comme une page texte épurée, dans l'esprit de
ce qu'Invidious fait pour YouTube ou de ce que Nitter faisait pour Twitter.

L'application peut aussi mettre en proxy les gists GitHub intégrés aux
articles. Sans identifiants pour l'API GitHub, le proxy de gists est limité
par GitHub à 60 requêtes par heure ; la question posée à l'installation et le
panneau de configuration de l'app permettent d'ajouter un jeton personnel
avec le scope gist.

À noter : Medium bloque activement les serveurs qui proxifient son contenu.
L'instance publique scribe.rip est actuellement bloquée en amont, et le
développeur amont a indiqué ne pas vouloir contourner ces blocages. Votre
propre instance sera ou non accessible selon la politique actuelle de Medium
envers son adresse IP. Voir aussi des projets alternatifs comme LibMedium.
