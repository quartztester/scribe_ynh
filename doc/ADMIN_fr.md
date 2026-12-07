# Scribe

Scribe n'a ni comptes utilisateurs ni interface d'administration : c'est un
proxy public. Le contrôle d'accès est géré par YunoHost : l'app est installée
publique par défaut et peut être restreinte aux utilisateurs enregistrés depuis
*Admin YunoHost > Applications > Scribe > Permissions*.

## Identifiants pour le proxy de gists GitHub

Sans identifiants API GitHub, les gists intégrés aux articles proxifiés sont
limités à 60 requêtes par heure. Pour relever cette limite, renseignez un
jeton personnel avec le seul scope `gist` dans le panneau de configuration de
l'app. Les changements prennent effet au redémarrage automatique du service.

## Installation dans un sous-dossier non supportée

Scribe génère des liens absolus `/css/...`, `/js/...` et des liens d'articles
absolus : il doit donc être servi à la racine d'un domaine ou sous-domaine.
Si vous l'avez installé dans un sous-dossier, déplacez-le avec
`yunohost app change-url`.

## Medium bloque les serveurs proxy

Medium bloque les requêtes de nombreuses adresses IP de serveurs, y compris
l'instance officielle scribe.rip. Si votre instance affiche « It appears that
Medium has been blocking requests from this server », essayez une autre
IP/instance, ou un autre projet comme LibMedium.
