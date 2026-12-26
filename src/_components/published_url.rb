# Links to a page or an article only once it is published, so that the site never has a dead link.
module PublishedUrl
  # Takes the French path and returns it in the current language, or nil when there is nothing there.
  def published_url(path)
    path = "/#{site.locale}#{path}" unless site.locale == site.config.default_locale
    path if (site.collections.pages.resources + site.collections.posts.resources).any? { |resource| resource.relative_url == path }
  end
end
