# Projet 07 — Sécuriser un hôte Linux et ses conteneurs Docker

> Sécurité des systèmes d'exploitation 

## Pourquoi ce projet ?

Quand on lance un conteneur Docker, on a l'impression qu'il vit dans sa propre bulle. En réalité, il partage le noyau de la machine qui l'héberge. Mal configuré, il peut lire ou modifier des fichiers système, consommer toute la mémoire ou parler à des services qu'il ne devrait même pas voir.

Le but ici était simple : déployer une petite application web et m'assurer que, même si quelqu'un réussissait à la pirater, il resterait coincé dans le conteneur.

## Ce que j'ai fait, concrètement

- **J'ai verrouillé l'accès à Docker lui-même.** Le socket n'est ouvert qu'au groupe `docker`, et j'ai activé les *user namespaces* : le « root » du conteneur n'est plus qu'un utilisateur sans droits sur l'hôte.
- **J'ai construit une image propre et légère.** Base officielle Alpine épinglée par son empreinte, sans `pip` ni gestionnaire de paquets une fois construite.
- **L'appli ne tourne jamais en root.** Elle utilise un utilisateur dédié, et je lui ai retiré toutes les *capabilities* Linux.
- **Pas de mode privilégié, pas de montages dangereux.** La configuration est montée en lecture seule, et le système de fichiers du conteneur aussi.
- **J'ai posé des limites.** Un demi-CPU, 128 Mo de RAM et 64 processus au maximum. Au-delà, le noyau coupe.
- **J'ai cloisonné le réseau.** Le backend n'a pas accès à Internet, les conteneurs ne se parlent que s'ils en ont besoin, et l'appli n'est joignable que depuis la machine autorisée.

## Est-ce que ça marche vraiment ?

Je l'ai vérifié en essayant de « casser » les protections :
- écrire dans `/etc` de l'hôte depuis un conteneur → **Permission denied** ;
- lancer un conteneur en `--privileged` → **refusé** ;
- dépasser la limite mémoire → **processus tué** ;
- accéder à l'appli depuis une machine non autorisée → **délai dépassé**, alors que depuis Kali la page s'affiche.

## Captures d'écran
Toutes les preuves (configurations, tests et erreurs rencontrées) sont dans le dossier [Projet07-Captures](Projet07-Captures).
Le rapport complet : [Rapport-Projet07.pdf](Rapport-Projet07.pdf)
