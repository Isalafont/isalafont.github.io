# The four projects. A card links to its case study once that page is published.
class Organisms::ProjectGrid < Bridgetown::Component
  include PublishedUrl

  def initialize(page:, heading:)
    @site = page.site
    @heading = heading
  end
end
