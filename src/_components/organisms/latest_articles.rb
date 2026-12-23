class Organisms::LatestArticles < Bridgetown::Component
  include PublishedUrl

  COUNT = 3

  def initialize(page:)
    @site = page.site
  end

  def articles
    @articles ||= site.collections.posts.resources
      .select { |article| article.data.locale == site.locale }
      .first(COUNT)
  end

  def render?
    articles.any?
  end
end
