# Links to the blog pages: all the articles, then one page per topic that has articles.
class Molecules::TopicFilter < Bridgetown::Component
  include PublishedArticles

  def initialize(page:)
    @page = page
    @site = page.site
  end

  def entries
    site.collections.pages.resources
      .select { |page| page.data.layout == "blog" && page.data.locale == site.locale }
      .select { |page| published_articles(topic: page.data.topic).any? }
      .sort_by { |page| page.data.filter_position }
  end
end
