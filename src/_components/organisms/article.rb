# Wraps the text of an article, given as a block and written in Markdown.
class Organisms::Article < Bridgetown::Component
  def initialize(article:)
    @article = article
  end
end
