# What a client is looking for, the answer, and a past project as evidence.
class Molecules::Need < Bridgetown::Component
  include PublishedUrl

  def initialize(need:, page:)
    @need = need
    @site = page.site
  end
end
