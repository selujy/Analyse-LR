# Instructions

Pour pouvoir compiler le projet sur votre ordinateur, il vous faut installer les librairies flex et bison.

- Sur linux (ubuntu) cela se fait par la commande :
  
  sudo apt-get install flex bison
  
  (ou équivalent sur d'autres distributions)

- Sur mac, ces librairies sont installées en standard. Si ce n'est pas le cas pour vous, cela peut s'installer via homebrew (cf https://brew.sh/index_fr)

  brew install flex bison

- sur windows, je ne sais pas, à vous de chercher.

# Compte rendu


## Partie 1
La grammaire obtenue : 
    S -> DS | Ɛ
    D -> x = E
    E -> E[E] | A
    A -> A + M | A - M | M
    M -> M * P | M / P | P
    P -> F | F^P
    F -> a | x | (E)

## Partie 2
La grammaire utilisée :
    E -> E M | Ɛ
    M -> A; | S;
    A -> x = A | S
    S -> S+S | S-S | S*S | S/S | S^S | S[S] | (S) | x | a


## Difficultés rencontrées

J'ai eu beaucoup de problèmes avec assign1 notamment avec les modulo et surtout les modulos imbriqués. Je suis donc passé a la suite sans avoir le temps d'y revenir.
Sur assign2, quelques problèmes avec les assignations simples et avec la table des symboles pour lesquels je n'ai pas trop compris pourquoi parfois ça marchait et parfois non.

## Remarques éventuelles
