# Links to a page only once it is published, so that the site never has a dead link.
module PublishedUrl
  # Takes the French path and returns it in the current language, or nil when there is no such page.
  def published_url(path)
    path = "/#{site.locale}#{path}" unless site.locale == site.config.default_locale
    path if site.collections.pages.resources.any? { |page| page.relative_url == path }
  end
end
