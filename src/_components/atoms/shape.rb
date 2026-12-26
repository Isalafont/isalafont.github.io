# Decorative shape in a flat ink, with its outline printed out of register.
class Atoms::Shape < Bridgetown::Component
  FILLS = {
    square: "M0 0H68V68H0Z",
    circle: "M68 34A34 34 0 1 1 0 34A34 34 0 1 1 68 34Z",
    triangle: "M34 0L63.445 51H4.555Z",
    quarter: "M0 0H68A68 68 0 0 1 0 68Z"
  }.freeze

  # Drawn inside the edges of the shape, hence slightly smaller
  OUTLINES = {
    square: "M13 13H79V79H13Z",
    circle: "M79 46A33 33 0 1 1 13 46A33 33 0 1 1 79 46Z",
    triangle: "M46 14L73.713 62H18.287Z",
    quarter: "M13 13H78.985A67 67 0 0 1 13 78.985Z"
  }.freeze

  def initialize(name:)
    raise ArgumentError, "unknown shape: #{name}" unless FILLS.key?(name)

    @name = name
  end
end
