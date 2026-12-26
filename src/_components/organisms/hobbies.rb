# Knitting, photography and mountains, described in the front matter of the page.
class Organisms::Hobbies < Bridgetown::Component
  def initialize(page:)
    @hobbies = page.data.hobbies
  end
end
