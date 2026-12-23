# Paragraph with its title on the left, or above it on smaller screens.
class Molecules::TitledText < Bridgetown::Component
  def initialize(title:, text:)
    @title = title
    @text = text
  end
end
