# The button opens an email or, until there is an address to publish, LinkedIn.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:, title_style: "heading-section")
    @links = metadata.links
    @title_style = title_style
  end
end
