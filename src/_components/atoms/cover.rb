# Wide framed image with an offset block of ink. Without alternative text, it is decorative.
class Atoms::Cover < Bridgetown::Component
  INKS = %i[magenta yellow].freeze

  def initialize(src:, width:, height:, alt: "", ink: :magenta)
    raise ArgumentError, "unknown cover ink: #{ink}" unless INKS.include?(ink)

    @src = src
    @width = width
    @height = height
    @alt = alt
    @ink = ink
  end
end
