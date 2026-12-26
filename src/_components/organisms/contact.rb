# The button opens an email or, until there is an address to publish, LinkedIn.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:)
    @links = metadata.links
  end
end
