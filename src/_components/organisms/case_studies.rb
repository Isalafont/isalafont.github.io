# The live projects, with a link to the page that lists them all.
class Organisms::CaseStudies < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @page = page
    @site = page.site
  end
end
