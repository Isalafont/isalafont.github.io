# Title of the page, needs of clients and a first step for those who hesitate, described in its front matter.
class Organisms::Services < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @services = page.data
    @site = page.site
  end
end
