# Ways to follow the blog. The form is published once the newsletter service has an address.
class Molecules::Subscription < Bridgetown::Component
  def initialize(metadata:)
    @feed = metadata.links.rss
    @newsletter = metadata.newsletter
  end

  def form?
    @newsletter || Bridgetown.env.development?
  end
end
