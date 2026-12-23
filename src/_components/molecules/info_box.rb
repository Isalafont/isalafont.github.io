# Small framed box with a title. The content is given as a block.
class Molecules::InfoBox < Bridgetown::Component
  def initialize(title:)
    @title = title
  end
end
