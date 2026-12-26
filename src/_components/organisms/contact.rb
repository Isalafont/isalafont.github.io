# The button opens an email or, until there is an address to publish, LinkedIn.
# The address is also written out, for visitors whose browser opens no mail application.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:, title_style: "heading-section")
    @links = metadata.links
    @title_style = title_style
  end

  def address
    @links.email&.delete_prefix("mailto:")
  end
end
