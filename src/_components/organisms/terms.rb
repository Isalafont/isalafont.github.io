# Practical terms of a contract, described in the front matter of the page.
class Organisms::Terms < Bridgetown::Component
  def initialize(page:)
    @terms = page.data.terms
  end

  # A term without a value only shows in development.
  def items
    return @terms.items if Bridgetown.env.development?

    @terms.items.select(&:value)
  end
end
