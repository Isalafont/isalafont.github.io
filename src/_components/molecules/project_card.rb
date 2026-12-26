# With a URL, the project is live: link to the case study, shadow on hover and focus.
# Without one, nothing suggests a click. The text is written in Markdown.
class Molecules::ProjectCard < Bridgetown::Component
  def initialize(title:, text:, tag:, heading: :h3, ink: :yellow, url: nil, link: nil, subtitle: nil, topics: [], featured: false)
    @title = title
    @text = text
    @tag = tag
    @heading = heading
    @ink = ink
    @url = url
    @link = link
    @subtitle = subtitle
    @topics = topics
    @featured = featured
  end

  def classes
    ["project-card", ("project-card--featured" if @featured), ("project-card--live" if @url)].compact.join(" ")
  end
end
