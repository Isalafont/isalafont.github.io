# Title and introduction of a page, with an optional block below them.
class Organisms::PageHeader < Bridgetown::Component
  INKS = %i[magenta cyan].freeze

  def initialize(title:, lead:, ink:)
    raise ArgumentError, "unknown highlight ink: #{ink}" unless INKS.include?(ink)

    @title = title
    @lead = lead
    @ink = ink
  end
end
