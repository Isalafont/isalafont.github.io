# A page joins the menu by declaring its position: "navigation: 2".
class Molecules::Navigation < Bridgetown::Component
  def initialize(page:)
    @page = page
    @site = page.site
  end

  def entries
    site.collections.pages.resources
      .select { |page| page.data.navigation && page.data.locale == site.locale }
      .sort_by { |page| page.data.navigation }
  end

  # "page" for the page itself, "true" for the section it belongs to
  def current(entry)
    return "page" if entry == @page

    "true" if entry != entries.first && @page.relative_url.start_with?(entry.relative_url)
  end
end
