# Lien présenté en bouton si une adresse est donnée, vrai bouton sinon.
class Atoms::Bouton < Bridgetown::Component
  TYPES = %i[principal appel secondaire].freeze
  TAILLES = { standard: "ui-bouton", grand: "ui-bouton-grand" }.freeze

  def initialize(texte:, url: nil, type: :principal, taille: :standard)
    raise ArgumentError, "type de bouton inconnu : #{type}" unless TYPES.include?(type)

    @texte = texte
    @url = url
    @classes = "bouton bouton--#{type} bouton--#{taille} #{TAILLES.fetch(taille)}"
  end
end
