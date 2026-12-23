# Avec une adresse, le projet est en production : lien vers l’étude, ombre au survol et au focus.
# Sans adresse, il est en cours : rien ne suggère un clic.
class Molecules::CarteProjet < Bridgetown::Component
  def initialize(titre:, texte:, etiquette:, url: nil)
    @titre = titre
    @texte = texte
    @etiquette = etiquette
    @url = url
  end
end
