"""Étapes Behave de la fonctionnalité « Saisie des notes »."""
from behave import then, when


@when('j\'ajoute l\'EC "{nom}" avec le coefficient "{coefficient}" et la note "{note}"')
def etape_ajouter_ec(context, nom, coefficient, note):
    context.page_notes.ajouter_ec(nom, coefficient, note)


@when('j\'ajoute un EC sans nom avec le coefficient "{coefficient}" et la note "{note}"')
def etape_ajouter_ec_sans_nom(context, coefficient, note):
    context.page_notes.ajouter_ec("", coefficient, note)


@then('le tableau contient l\'EC "{nom}" avec le coefficient "{coefficient}" et la note "{note}"')
def etape_tableau_contient_ec(context, nom, coefficient, note):
    ec_attendu = {"nom": nom, "coef": coefficient, "note": note}
    assert ec_attendu in context.page_notes.lignes(), (
        f"L'EC attendu n'a pas été trouvé : {ec_attendu}"
    )


@then('je vois le message d\'erreur "{message}"')
def etape_message_erreur(context, message):
    message_affiche = context.page_notes.message_erreur()
    assert message_affiche == message, (
        f"Message attendu : {message!r}, "
        f"message affiché : {message_affiche!r}"
    )


@then("le message d'erreur est vide")
def etape_message_erreur_vide(context):
    message_affiche = context.page_notes.message_erreur()
    assert message_affiche == "", (
        f"Message d'erreur inattendu : {message_affiche!r}"
    )


@then("le tableau ne contient aucun EC")
def etape_tableau_vide(context):
    assert context.page_notes.lignes() == [], (
        f"Le tableau devait être vide : {context.page_notes.lignes()!r}"
    )
