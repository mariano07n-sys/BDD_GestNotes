# language: fr
Fonctionnalité: Modification de la note d'un élément constitutif
  En tant qu'enseignant
  Je veux modifier la note d'un EC déjà saisi
  Afin que la moyenne, la mention et la décision soient mises à jour

  Contexte:
    Étant donné que je suis connecté en tant qu'enseignant
    Et que j'ai ajouté l'EC "Analyse" avec le coefficient "2" et la note "10"

  Scénario: Modifier la note d'un EC existant et mettre à jour les résultats
    Quand je modifie la note de l'EC "Analyse" à "16"
    Alors le tableau contient l'EC "Analyse" avec le coefficient "2" et la note "16"
    Et la moyenne affichée est "16,00"
    Et la mention affichée est "Très bien"
    Et la décision affichée est "UE validée"

  Scénario: Introduire une note éliminatoire lors de la modification d'un EC
    Quand je modifie la note de l'EC "Analyse" à "4"
    Alors le tableau contient l'EC "Analyse" avec le coefficient "2" et la note "4"
    Et la décision affichée est "UE non validée"

  Scénario: Refuser une note hors plage lors de la modification d'un EC
    Quand je modifie la note de l'EC "Analyse" à "25"
    Alors je vois le message d'erreur "Note invalide"
    Et le tableau contient l'EC "Analyse" avec le coefficient "2" et la note "10"