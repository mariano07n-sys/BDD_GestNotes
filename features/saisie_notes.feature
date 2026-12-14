# language: fr
Fonctionnalité: Saisie des éléments constitutifs d'une UE
  En tant qu'enseignant
  Je veux saisir les éléments constitutifs
  Afin que les notes soient enregistrées et validées

  Contexte:
    Étant donné que je suis sur la page de connexion
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Alors la page de saisie des notes est affichée

  Scénario: État initial sans EC
    Alors le tableau ne contient aucun EC
    Et la moyenne affichée est "—"
    Et la mention affichée est "—"
    Et la décision affichée est "—"

  Plan du scénario: Ajouter un EC avec une note décimale
    Quand j'ajoute l'EC "Analyse" avec le coefficient "3" et la note "<note>"
    Alors le tableau contient l'EC "Analyse" avec le coefficient "3" et la note "<note_affichée>"
    Et le message d'erreur est vide

    Exemples:
      | note  | note_affichée |
      | 14,5  | 14,5          |
      | 14.5  | 14,5          |

  Scénario: Refuser un EC sans nom
    Quand j'ajoute un EC sans nom avec le coefficient "1" et la note "12"
    Alors je vois le message d'erreur "Le nom de l'EC est obligatoire"
    Et le tableau ne contient aucun EC

  Plan du scénario: Refuser une note invalide
    Quand j'ajoute l'EC "Analyse" avec le coefficient "2" et la note "<note>"
    Alors je vois le message d'erreur "Note invalide"
    Et le tableau ne contient aucun EC

    Exemples:
      | note  |
      | -0.1  |
      | 20.1  |
      | abc   |
      | 12abc |
      | 14a5  |

  Plan du scénario: Refuser un coefficient invalide
    Quand j'ajoute l'EC "Analyse" avec le coefficient "<coefficient>" et la note "12"
    Alors je vois le message d'erreur "Coefficient invalide"
    Et le tableau ne contient aucun EC

    Exemples:
      | coefficient |
      | 0           |
      | 11          |
      | 1,5         |
      | abc         |