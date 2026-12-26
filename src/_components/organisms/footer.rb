# Two rows: the logo, the career and the contact links, then the copyright and the links about the site.
class Organisms::Footer < Bridgetown::Component
  include PublishedUrl

  SITE_LINKS = %w[rss legal_notice accessibility].freeze

  def initialize(page:, metadata:)
    @page = page
    @site = page.site
    @metadata = metadata
  end

  def contact_links
    { "career" => published_url("/parcours/") }.merge(@metadata.links.except(*SITE_LINKS))
  end

  def site_links
    { "site_map" => published_url("/plan-du-site/") }.merge(@metadata.links.slice(*SITE_LINKS))
  end
end
