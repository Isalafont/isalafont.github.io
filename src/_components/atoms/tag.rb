# Filled by default. Outlined, it marks the outcome of a case study, in the ink of that study.
class Atoms::Tag < Bridgetown::Component
  FILLED_INKS = %i[yellow cyan magenta white].freeze
  OUTLINED_INKS = %i[magenta cyan].freeze

  def initialize(text:, ink: :yellow, outlined: false)
    inks = outlined ? OUTLINED_INKS : FILLED_INKS
    raise ArgumentError, "unknown tag ink: #{ink}" unless inks.include?(ink)

    @text = text
    @variant = outlined ? "outlined-#{ink}" : ink
  end
end
