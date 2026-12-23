# With a URL, the project is live: link to the case study, shadow on hover and focus.
# Without one, it is in progress: nothing suggests a click.
class Molecules::ProjectCard < Bridgetown::Component
  def initialize(title:, text:, tag:, url: nil)
    @title = title
    @text = text
    @tag = tag
    @url = url
  end
end
