# The live projects, then those in progress unless told otherwise. A card links to its case study once that page is published.
class Organisms::ProjectGrid < Bridgetown::Component
  include PublishedUrl

  def initialize(page:, heading:, in_progress: true)
    @site = page.site
    @heading = heading
    @in_progress = in_progress
  end
end
