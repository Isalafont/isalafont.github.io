# Entoure le contenu donné en bloc. Décalé, il porte une ombre à l’encre choisie.
class Atoms::Cadre < Bridgetown::Component
  ENCRES = %i[magenta cyan].freeze

  def initialize(encre: nil)
    raise ArgumentError, "encre de cadre inconnue : #{encre}" unless encre.nil? || ENCRES.include?(encre)

    @classes = ["cadre", ("cadre--#{encre}" if encre)].compact.join(" ")
  end
end
