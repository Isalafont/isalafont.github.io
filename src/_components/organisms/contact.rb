# The button opens an email, above a link to LinkedIn. Until there is an address to publish, it leads to LinkedIn.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:)
    @links = metadata.links
  end
end
