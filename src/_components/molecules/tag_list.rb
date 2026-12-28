# One or more tags side by side, each in its own ink.
class Molecules::TagList < Bridgetown::Component
  # Inks by text, such as { "IA" => :yellow }
  def initialize(tags:)
    @tags = tags
  end
end
