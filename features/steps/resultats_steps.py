"""Étapes Behave de la fonctionnalité « Résultats d'une UE ».

Les interactions avec le navigateur restent dans les Page Objects ; ces étapes
se limitent à décrire les actions et observations du métier.
"""
from behave import given, then, when

from pages.page_connexion import PageConnexion
from pages.page_notes import PageNotes


@given("je suis connecté en tant qu'enseignant")
def etape_enseignant_connecte(context):
    page_connexion = PageConnexion(context.driver)
    page_connexion.ouvrir(context.url_app)
    page_connexion.se_connecter("prof@univ.edu", "Prof2026!")

    context.page_notes = PageNotes(context.driver)
    assert context.page_notes.est_affichee(), "La page de saisie des notes n'est pas affichée"


@when("j'ajoute les EC suivants :")
def etape_ajouter_plusieurs_ec(context):
    for ligne in context.table:
        context.page_notes.ajouter_ec(
            ligne["nom"], ligne["coefficient"], ligne["note"]
        )


@when('j\'ajoute l\'EC "{nom}" avec le coefficient "{coefficient}" et la note "{note}"')
def etape_ajouter_un_ec(context, nom, coefficient, note):
    context.page_notes.ajouter_ec(nom, coefficient, note)


@when('je supprime l\'EC "{nom}"')
def etape_supprimer_ec(context, nom):
    context.page_notes.supprimer_ec(nom)


@then('la moyenne affichée est "{moyenne}"')
def etape_moyenne(context, moyenne):
    assert context.page_notes.moyenne() == moyenne, (
        f"Moyenne attendue : {moyenne!r}, "
        f"moyenne affichée : {context.page_notes.moyenne()!r}"
    )


@then('la mention affichée est "{mention}"')
def etape_mention(context, mention):
    assert context.page_notes.mention() == mention, (
        f"Mention attendue : {mention!r}, "
        f"mention affichée : {context.page_notes.mention()!r}"
    )


@then('la décision affichée est "{decision}"')
def etape_decision(context, decision):
    assert context.page_notes.decision() == decision, (
        f"Décision attendue : {decision!r}, "
        f"décision affichée : {context.page_notes.decision()!r}"
    )


@then("le tableau contient uniquement les EC suivants :")
def etape_tableau_contient_uniquement(context):
    ec_attendus = [
        {
            "nom": ligne["nom"],
            "coef": ligne["coefficient"],
            "note": ligne["note"].replace(".", ","),
        }
        for ligne in context.table
    ]
    assert context.page_notes.lignes() == ec_attendus, (
        f"EC attendus : {ec_attendus!r}, "
        f"EC affichés : {context.page_notes.lignes()!r}"
    )
