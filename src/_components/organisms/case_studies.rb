# A card links to its case study once that page is published.
class Organisms::CaseStudies < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @site = page.site
  end
end
