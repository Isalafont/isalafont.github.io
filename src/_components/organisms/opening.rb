# First words of the About page beside the floppy disk, described in the front matter of the page.
class Organisms::Opening < Bridgetown::Component
  def initialize(page:)
    @opening = page.data.opening
  end
end
