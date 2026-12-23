# Petit angle décoratif, ignoré des lecteurs d’écran.
class Atoms::Puce < Bridgetown::Component
  ENCRES = %i[cyan magenta jaune].freeze

  def initialize(encre: :cyan)
    raise ArgumentError, "encre de puce inconnue : #{encre}" unless ENCRES.include?(encre)

    @encre = encre
  end
end
