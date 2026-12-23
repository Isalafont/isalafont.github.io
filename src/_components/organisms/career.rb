# Work history and side boxes, described in the front matter of the page.
class Organisms::Career < Bridgetown::Component
  include PublishedUrl

  def initialize(page:, metadata:)
    @career = page.data
    @links = metadata.links
    @resume = metadata.resume
    @site = page.site
  end

  # Without a file, the button only shows in development.
  def resume?
    @resume || Bridgetown.env.development?
  end

  # Until there is an address to publish, the link leads to the contact block.
  def contact_url
    @links.email || "#{published_url("/")}#contact"
  end
end
