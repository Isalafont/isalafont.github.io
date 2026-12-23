class Molecules::FactSheet < Bridgetown::Component
  INKS = %i[cyan magenta].freeze

  def initialize(facts:, ink: :cyan)
    raise ArgumentError, "unknown fact sheet ink: #{ink}" unless INKS.include?(ink)

    @facts = facts
    @ink = ink
  end
end
