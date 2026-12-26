# Story framed like a camera picture, with a timecode, a slate and a subtitle, described in the front matter of the page.
class Organisms::Viewfinder < Bridgetown::Component
  def initialize(page:)
    @viewfinder = page.data.viewfinder
  end
end
