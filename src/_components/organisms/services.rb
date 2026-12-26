# Title of the page, then the needs of clients, described in its front matter.
class Organisms::Services < Bridgetown::Component
  def initialize(page:)
    @page = page
    @services = page.data
  end
end
