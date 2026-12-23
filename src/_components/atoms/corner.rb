# Corner of an open frame: two offset, overprinted inks. Decorative, ignored by screen readers.
class Atoms::Corner < Bridgetown::Component
  POSITIONS = { top_right: "top-right", bottom_left: "bottom-left" }.freeze

  def initialize(position:)
    @position = POSITIONS.fetch(position)
  end
end
