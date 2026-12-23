# Line in a list of articles. The detailed version adds the reading time and the summary.
class Molecules::ArticleRow < Bridgetown::Component
  include ArticleDetails

  def initialize(article:, detailed: false)
    @article = article
    @detailed = detailed
  end
end
