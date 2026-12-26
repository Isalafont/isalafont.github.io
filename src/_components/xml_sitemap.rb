# Addresses given to search engines, each one published in the current language.
class XmlSitemap < Bridgetown::Component
  include IndexablePages

  def initialize(site:)
    @site = site
  end
end
