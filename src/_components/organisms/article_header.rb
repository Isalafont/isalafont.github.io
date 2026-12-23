class Organisms::ArticleHeader < Bridgetown::Component
  include ArticleDetails
  include PublishedUrl

  def initialize(article:)
    @article = article
    @site = article.site
  end

  # Splits the title around the words to highlight, if any
  def title_parts
    @article.data.title.partition(@article.data.highlight.to_s)
  end
end
