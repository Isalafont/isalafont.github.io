class Organisms::Footer < Bridgetown::Component
  include PublishedUrl

  def initialize(page:, metadata:)
    @page = page
    @site = page.site
    @metadata = metadata
  end

  def links
    return @metadata.links if Bridgetown.env.development?

    @metadata.links.select { |_name, url| url }
  end

  def site_map_url
    published_url("/plan-du-site/")
  end
end
