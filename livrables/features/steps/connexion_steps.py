"""Étapes (step definitions) de la fonctionnalité « Connexion »."""
from behave import given, when, then

from pages.page_connexion import PageConnexion
from pages.page_notes import PageNotes


@given("je suis sur la page de connexion")
def etape_page_connexion(context):
    context.page_connexion = PageConnexion(context.driver)
    context.page_connexion.ouvrir(context.url_app)
    assert context.page_connexion.est_affichee()


@when('je me connecte avec l\'e-mail "{email}" et le mot de passe "{mot_de_passe}"')
def etape_se_connecter(context, email, mot_de_passe):
    context.page_connexion.se_connecter(email, mot_de_passe)


@when("je me déconnecte")
def etape_se_deconnecter(context):
    page = getattr(context, "page_notes", None) or PageNotes(context.driver)
    context.page_notes = page
    page.se_deconnecter()


@then("la page de saisie des notes est affichée")
def etape_page_notes_affichee(context):
    context.page_notes = PageNotes(context.driver)
    assert context.page_notes.est_affichee(), "La page des notes n'est pas affichée"


@then("la page de connexion est affichée")
def etape_page_connexion_affichee(context):
    page = getattr(context, "page_connexion", None) or PageConnexion(context.driver)
    context.page_connexion = page
    assert page.est_affichee(), "La page de connexion n'est pas affichée"


@then('le message de connexion est "{message}"')
def etape_message_connexion(context, message):
    page = getattr(context, "page_connexion", None) or PageConnexion(context.driver)
    context.page_connexion = page
    assert page.message() == message, f"Message attendu : '{message}', affiché : '{page.message()}'"


@then("le bouton de connexion est désactivé")
def etape_bouton_connexion_desactive(context):
    page = getattr(context, "page_connexion", None) or PageConnexion(context.driver)
    context.page_connexion = page
    assert not page.bouton_connexion_actif(), "Le bouton de connexion devrait être désactivé"


@then('je vois "{texte}"')
def etape_je_vois(context, texte):
    page = getattr(context, "page_notes", None) or context.page_connexion
    assert page.contient_texte(texte), f"Texte introuvable : {texte}"
    

@when('je me connecte avec l\'e-mail "" et le mot de passe "Prof2026!"')
def etape_connexion_email_vide(context):
    context.page_connexion.se_connecter("", "Prof2026!")


@when('je me connecte avec l\'e-mail "prof@univ.edu" et le mot de passe ""')
def etape_connexion_mdp_vide(context):
    context.page_connexion.se_connecter("prof@univ.edu", "")


@when('je me connecte avec l\'e-mail "" et le mot de passe ""')
def etape_connexion_tous_vides(context):
    context.page_connexion.se_connecter("", "")