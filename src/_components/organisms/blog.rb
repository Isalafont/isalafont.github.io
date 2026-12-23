# List of articles, limited to a topic when the page has one.
class Organisms::Blog < Bridgetown::Component
  include PublishedArticles

  def initialize(page:)
    @page = page
    @site = page.site
  end

  def articles
    published_articles(topic: @page.data.topic)
  end
end
