# Large title on the left, story on the right, described in the front matter of the page.
class Organisms::FirstBusiness < Bridgetown::Component
  def initialize(page:)
    @first_business = page.data.first_business
  end
end
