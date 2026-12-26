class Organisms::Offer < Bridgetown::Component
  REFERENCES = { "DINUM" => :magenta, "JOGL" => :cyan, "Le Wagon" => :yellow }.freeze

  def initialize(metadata:)
    @email = metadata.links.email
  end
end
