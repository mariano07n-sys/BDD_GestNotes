# language: fr
Fonctionnalité: Résultats d'une UE
  En tant qu'enseignant
  Je veux consulter les résultats calculés à partir des EC saisis
  Afin de connaître la moyenne, la mention et la décision de l'UE

  Contexte:
    Étant donné que je suis connecté en tant qu'enseignant

  Scénario: Calculer la moyenne pondérée de trois EC
    Quand j'ajoute les EC suivants :
      | nom           | coefficient | note |
      | Analyse       | 3           | 14   |
      | Algèbre       | 2           | 10   |
      | Programmation | 1           | 12   |
    Alors la moyenne affichée est "12,33"
    Et la mention affichée est "Assez bien"
    Et la décision affichée est "UE validée"

  Plan du scénario: Attribuer la mention correspondant à chaque valeur limite
    Quand j'ajoute l'EC "Analyse" avec le coefficient "1" et la note "<note>"
    Alors la moyenne affichée est "<moyenne>"
    Et la mention affichée est "<mention>"

    Exemples:
      | note  | moyenne | mention     |
      | 0     | 0,00    | Ajourné     |
      | 9     | 9,00    | Ajourné     |
      | 9.99  | 9,99    | Ajourné     |
      | 10    | 10,00   | Passable    |
      | 11.99 | 11,99   | Passable    |
      | 12    | 12,00   | Assez bien |
      | 13.99 | 13,99   | Assez bien |
      | 14    | 14,00   | Bien        |
      | 15.99 | 15,99   | Bien        |
      | 16    | 16,00   | Très bien   |
      | 20    | 20,00   | Très bien   |

  Plan du scénario: Prendre en compte une note éliminatoire
    Quand j'ajoute les EC suivants :
      | nom       | coefficient | note          |
      | EC faible | 1           | <note_faible> |
      | EC fort   | 1           | <note_forte>  |
    Alors la moyenne affichée est "10,00"
    Et la décision affichée est "<decision>"

    Exemples:
      | note_faible | note_forte | decision        |
      | 4           | 16         | UE non validée |
      | 5           | 15         | UE validée     |

  Scénario: Mettre à jour le tableau et les résultats après la suppression d'un EC
    Quand j'ajoute les EC suivants :
      | nom     | coefficient | note |
      | Analyse | 1           | 8    |
      | Algèbre | 1           | 16   |
    Et je supprime l'EC "Analyse"
    Alors le tableau contient uniquement les EC suivants :
      | nom     | coefficient | note |
      | Algèbre | 1           | 16   |
    Et la moyenne affichée est "16,00"
    Et la mention affichée est "Très bien"
    Et la décision affichée est "UE validée"