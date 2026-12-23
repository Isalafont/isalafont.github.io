# Articles in the current language, most recent first.
module PublishedArticles
  # A category such as "Accessibilité & IA" belongs to both topics
  def published_articles(topic: nil)
    site.collections.posts.resources.select do |article|
      article.data.locale == site.locale && (topic.nil? || article.data.category.split(" & ").include?(topic))
    end
  end
end
