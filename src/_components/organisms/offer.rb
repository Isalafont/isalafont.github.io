class Organisms::Offer < Bridgetown::Component
  include PublishedUrl

  REFERENCES = { "DINUM" => :magenta, "JOGL" => :cyan, "Le Wagon" => :yellow }.freeze

  def initialize(page:)
    @site = page.site
  end
end
