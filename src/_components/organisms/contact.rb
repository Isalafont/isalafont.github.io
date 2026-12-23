# The button opens an email. Until there is an address to publish, it leads to LinkedIn.
class Organisms::Contact < Bridgetown::Component
  def initialize(metadata:)
    @links = metadata.links
  end

  def button_text
    @links.email ? @links.email.delete_prefix("mailto:") : t("contact.linkedin")
  end

  def button_url
    @links.email || @links.linkedin
  end
end
