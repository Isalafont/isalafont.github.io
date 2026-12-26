# Error page: the shapes of the site have slipped out of the picture.
class Organisms::NotFound < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @page = page
    @site = page.site
  end
end
