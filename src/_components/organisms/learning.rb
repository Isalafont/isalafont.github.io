# Two topics, each with a small illustration, described in the front matter of the page.
class Organisms::Learning < Bridgetown::Component
  def initialize(page:)
    @learning = page.data.learning
  end
end
