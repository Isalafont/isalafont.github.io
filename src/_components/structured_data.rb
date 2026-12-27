# Schema.org description of a page, of its author and of the site.
class StructuredData
  def initialize(page:, metadata:, title:, image:)
    @page = page
    @site = page.site
    @metadata = metadata
    @title = title
    @image = image
  end

  # A text containing "</script>" would close the tag that holds the data
  def to_script
    JSON.generate("@context" => "https://schema.org", "@graph" => graph).gsub("</", "<\\/").html_safe
  end

  private

  def graph
    [website, person, article? ? article : web_page, breadcrumb].compact
  end

  def website
    {
      "@type" => "WebSite",
      "@id" => id("website"),
      "url" => url("/"),
      "name" => @metadata.title,
      "inLanguage" => language,
      "publisher" => reference("person")
    }
  end

  def person
    {
      "@type" => "Person",
      "@id" => id("person"),
      "name" => @metadata.title,
      "jobTitle" => @metadata.job_title,
      "url" => url("/"),
      "image" => url(@metadata.portrait),
      "knowsAbout" => @metadata.topics,
      "sameAs" => @metadata.links.values_at("linkedin", "github", "x").compact
    }
  end

  def web_page
    type = @page.data.page_type || "WebPage"
    page = { "@type" => type, "name" => @title, **common_properties }
    page["mainEntity"] = reference("person") if type == "ProfilePage"
    page
  end

  def article
    {
      "@type" => "BlogPosting",
      "headline" => @page.data.title,
      "datePublished" => @page.date.to_date.iso8601,
      "author" => reference("person"),
      "image" => url(@image),
      "mainEntityOfPage" => @page.absolute_url,
      **common_properties
    }
  end

  def common_properties
    {
      "url" => @page.absolute_url,
      "description" => @page.data.meta_description,
      "inLanguage" => language,
      "isPartOf" => reference("website")
    }.compact
  end

  # Only for the pages below another one, such as an article below the blog
  def breadcrumb
    return unless parent

    items = [parent, @page].each.with_index(1).map do |page, position|
      { "@type" => "ListItem", "position" => position, "name" => page.data.title, "item" => page.absolute_url }
    end
    { "@type" => "BreadcrumbList", "itemListElement" => items }
  end

  def parent
    @parent ||= @site.collections.pages.resources.find do |page|
      page.relative_url == "#{File.dirname(@page.relative_url)}/" && page.relative_url != home_path
    end
  end

  def home_path
    @site.locale == @site.config.default_locale ? "/" : "/#{@site.locale}/"
  end

  def article?
    @page.collection.label == "posts"
  end

  def language
    @site.locale.to_s
  end

  def reference(name)
    { "@id" => id(name) }
  end

  def id(name)
    url("/##{name}")
  end

  def url(path)
    "#{@site.config.url}#{path}"
  end
end
