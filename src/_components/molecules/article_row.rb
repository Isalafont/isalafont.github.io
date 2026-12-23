class Molecules::ArticleRow < Bridgetown::Component
  include ArticleInk

  def initialize(article:)
    @article = article
  end
end
