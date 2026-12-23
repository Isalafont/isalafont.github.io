# A card links to its case study once that page is published.
# The page declares which one it is: "case_study: datapass".
class Organisms::CaseStudies < Bridgetown::Component
  def initialize(page:)
    @site = page.site
  end

  def url_for(case_study)
    site.collections.pages.resources
      .find { |page| page.data.case_study == case_study && page.data.locale == site.locale }
      &.relative_url
  end
end
