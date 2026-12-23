class Molecules::AuthorCard < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @site = page.site
  end
end
