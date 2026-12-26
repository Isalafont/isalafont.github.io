# Row of links in the footer. In development, a link without a URL shows up followed by "[adresse]".
class Molecules::FooterLinks < Bridgetown::Component
  def initialize(links:, page:)
    @links = Bridgetown.env.development? ? links : links.compact
    @page = page
  end
end
