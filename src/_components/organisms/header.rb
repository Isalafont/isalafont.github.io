class Organisms::Header < Bridgetown::Component
  def initialize(page:)
    @page = page
    @site = page.site
  end

  def home_url
    site.locale == site.config.default_locale ? "/" : "/#{site.locale}/"
  end
end
