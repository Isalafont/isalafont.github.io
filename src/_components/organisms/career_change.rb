# Portrait beside the story, described in the front matter of the page.
class Organisms::CareerChange < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @career_change = page.data.career_change
    @site = page.site
  end
end
