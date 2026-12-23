class Organisms::ArticleHeader < Bridgetown::Component
  include ArticleInk
  include PublishedUrl

  WORDS_PER_MINUTE = 200

  def initialize(article:, text:)
    @article = article
    @text = text
    @site = article.site
  end

  # Splits the title around the words to highlight, if any
  def title_parts
    @article.data.title.partition(@article.data.highlight.to_s)
  end

  def reading_time
    words = @text.gsub(/<[^>]+>/, " ").scan(/[[:alnum:]’'-]+/).size
    (words / WORDS_PER_MINUTE.to_f).ceil
  end
end
