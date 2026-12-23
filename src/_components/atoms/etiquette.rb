# Pleine par défaut. Cernée, elle signale le résultat d’une étude de cas, dans l’encre de l’étude.
class Atoms::Etiquette < Bridgetown::Component
  PLEINES = %i[jaune cyan magenta].freeze
  CERNEES = %i[magenta cyan].freeze

  def initialize(texte:, encre: :jaune, cernee: false)
    encres = cernee ? CERNEES : PLEINES
    raise ArgumentError, "encre d’étiquette inconnue : #{encre}" unless encres.include?(encre)

    @texte = texte
    @variante = cernee ? "cernee-#{encre}" : encre
  end
end
