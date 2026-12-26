# Two rows: the logo and the contact links, then the copyright and the links about the site.
class Organisms::Footer < Bridgetown::Component
  include PublishedUrl

  SITE_LINKS = %w[accessibility legal_notice].freeze

  def initialize(page:, metadata:)
    @page = page
    @site = page.site
    @metadata = metadata
  end

  def contact_links
    @metadata.links.except(*SITE_LINKS)
  end

  def site_links
    { "career" => published_url("/parcours/"), "site_map" => published_url("/plan-du-site/") }.merge(@metadata.links.slice(*SITE_LINKS))
  end
end
