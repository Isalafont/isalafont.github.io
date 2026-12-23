class Organisms::LatestArticles < Bridgetown::Component
  include PublishedArticles
  include PublishedUrl

  COUNT = 3

  def initialize(page:)
    @site = page.site
  end

  def articles
    @articles ||= published_articles.first(COUNT)
  end

  def render?
    articles.any?
  end
end
