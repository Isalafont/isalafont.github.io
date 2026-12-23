class Organisms::PiedDePage < Bridgetown::Component
  def initialize(metadata:)
    @metadata = metadata
  end

  def liens
    return @metadata.liens if Bridgetown.env.development?

    @metadata.liens.select { |_nom, adresse| adresse }
  end
end
