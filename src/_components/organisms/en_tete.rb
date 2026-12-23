class Organisms::EnTete < Bridgetown::Component
  def initialize(page:)
    @page = page
    @site = page.site
  end

  def accueil
    site.locale == site.config.default_locale ? "/" : "/#{site.locale}/"
  end
end
