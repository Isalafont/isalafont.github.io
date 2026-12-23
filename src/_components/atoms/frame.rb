# Wraps the content given as a block. With an ink, it casts an offset shadow in that color.
class Atoms::Frame < Bridgetown::Component
  INKS = %i[magenta cyan].freeze

  def initialize(ink: nil)
    raise ArgumentError, "unknown frame ink: #{ink}" unless ink.nil? || INKS.include?(ink)

    @classes = ["frame", ("frame--#{ink}" if ink)].compact.join(" ")
  end
end
