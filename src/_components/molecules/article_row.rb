class Molecules::ArticleRow < Bridgetown::Component
  def initialize(article:)
    @article = article
  end

  def ink
    @article.data.category.start_with?("IA") ? :yellow : :cyan
  end

  # Drafts only show in development
  def draft?
    @article.data.published == false
  end
end
