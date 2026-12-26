# Every published page, in the order of the menu. A new page joins the list by itself.
class Organisms::SiteMap < Bridgetown::Component
  include PublishedArticles

  def initialize(page:)
    @page = page
    @site = page.site
  end

  # Pages outside the menu come last
  def entries
    pages.select { |page| parent(page).nil? }.sort_by { |page| [page.data.navigation || Float::INFINITY, page.data.title] }
  end

  # The blog leads to its articles rather than to its filters, which list the same ones
  def children(entry)
    return published_articles if entry.data.layout == "blog"

    pages.select { |page| parent(page) == entry }
  end

  private

  # Leaves out this page, the feed and the pages only shown in development
  def pages
    @pages ||= site.collections.pages.resources.select do |page|
      page != @page && page.data.locale == site.locale && page.data.published != false &&
        page.data.topic.nil? && page.relative_url.end_with?("/")
    end
  end

  def parent(page)
    pages.find { |other| other != page && other != home && page.relative_url.start_with?(other.relative_url) }
  end

  def home
    @home ||= pages.min_by { |page| page.relative_url.length }
  end
end
