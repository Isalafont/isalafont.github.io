# Links to the articles published just before and just after this one.
class Molecules::ArticlePager < Bridgetown::Component
  include PublishedArticles

  def initialize(article:)
    @article = article
    @site = article.site
  end

  def previous_article
    published_articles[position + 1]
  end

  def next_article
    published_articles[position - 1] if position.positive?
  end

  def render?
    published_articles.size > 1
  end

  private

  def position
    published_articles.index(@article)
  end
end
