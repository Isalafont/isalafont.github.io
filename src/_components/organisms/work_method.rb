# Introduction on the left and list of principles, described in the front matter of the page.
class Organisms::WorkMethod < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @method = page.data.work_method
    @site = page.site
  end
end
