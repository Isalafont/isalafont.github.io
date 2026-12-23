# Small decorative corner, ignored by screen readers.
class Atoms::Bullet < Bridgetown::Component
  INKS = %i[cyan magenta yellow].freeze

  def initialize(ink: :cyan)
    raise ArgumentError, "unknown bullet ink: #{ink}" unless INKS.include?(ink)

    @ink = ink
  end
end
