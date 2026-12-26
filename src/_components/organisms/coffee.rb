# Closing invitation on a block of ink. The button opens an email or, until there is an address to publish, LinkedIn.
class Organisms::Coffee < Bridgetown::Component
  def initialize(page:, metadata:)
    @coffee = page.data.coffee
    @links = metadata.links
  end
end
