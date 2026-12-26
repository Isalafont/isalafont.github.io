# Pages offered to search engines, in the current language.
module IndexablePages
  include PublishedArticles

  def indexable_pages
    (site.collections.pages.resources + site.collections.posts.resources).select do |page|
      page.data.locale == site.locale && indexable?(page)
    end
  end

  # Leaves out the error page, the feeds, the pages only shown in development and the topics without any article
  def indexable?(page)
    page.relative_url.end_with?("/") && page.data.published != false &&
      (page.data.topic.nil? || published_articles(topic: page.data.topic).any?)
  end
end
