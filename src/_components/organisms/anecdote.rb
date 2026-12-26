# Short story in large letters on a block of ink, described in the front matter of the page.
class Organisms::Anecdote < Bridgetown::Component
  include PublishedUrl

  def initialize(page:)
    @anecdote = page.data.anecdote
    @site = page.site
  end
end
