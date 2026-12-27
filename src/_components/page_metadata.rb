# What search engines and social networks read about a page.
class PageMetadata < Bridgetown::Component
  include IndexablePages

  OPEN_GRAPH_LOCALES = { fr: "fr_FR", en: "en_US" }.freeze

  def initialize(page:, metadata:)
    @page = page
    @site = page.site
    @metadata = metadata
  end

  def title
    @page.data.meta_title || "#{@page.data.title} · #{@metadata.title}"
  end

  def description
    @page.data.meta_description
  end

  # The page's own image, or the one of the site
  def share_image
    @page.data.share_image || @metadata.share_image
  end

  def open_graph_type
    article? ? "article" : "website"
  end

  def open_graph_locale
    OPEN_GRAPH_LOCALES.fetch(site.locale)
  end

  def article?
    @page.collection.label == "posts"
  end

  def structured_data
    StructuredData.new(page: @page, metadata: @metadata, title:, image: share_image.src)
  end
end
