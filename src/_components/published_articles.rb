# Articles in the current language, most recent first.
module PublishedArticles
  def published_articles
    site.collections.posts.resources.select { |article| article.data.locale == site.locale }
  end
end
