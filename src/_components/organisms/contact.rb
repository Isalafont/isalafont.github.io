# Call to action at the bottom of a page, which may bring its own title and text.
# The button opens an email, next to a link to LinkedIn. Until there is an address to publish, it leads to LinkedIn.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:, title: nil, text: nil)
    @links = metadata.links
    @title = title
    @text = text
  end

  def title
    @title || t("contact.title")
  end

  def text
    @text || t("contact.text")
  end
end
