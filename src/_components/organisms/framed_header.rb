# Opening of an article or a case study, between two corners. The title and what follows are given as a block.
class Organisms::FramedHeader < Bridgetown::Component
  def initialize(back_text:, back_url:, tag:, ink: :yellow)
    @back_text = back_text
    @back_url = back_url
    @tag = tag
    @ink = ink
  end
end
