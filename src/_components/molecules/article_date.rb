# Publication date of an article. Drafts, which only show in development, have none.
class Molecules::ArticleDate < Bridgetown::Component
  def initialize(article:)
    @date = article.date unless article.data.published == false
  end
end
