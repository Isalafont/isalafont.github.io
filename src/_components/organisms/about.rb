class Organisms::About < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @site = page.site
  end
end
