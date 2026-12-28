# One or more tags side by side, in the same ink.
class Molecules::TagList < Bridgetown::Component
  def initialize(texts:, ink:)
    @texts = texts
    @ink = ink
  end
end
