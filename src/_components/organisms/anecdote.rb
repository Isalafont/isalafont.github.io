# Short story in large letters on a band of ink, described in the front matter of the page.
class Organisms::Anecdote < Bridgetown::Component
  def initialize(page:)
    @anecdote = page.data.anecdote
  end
end
