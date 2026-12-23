class Organisms::Footer < Bridgetown::Component
  def initialize(metadata:)
    @metadata = metadata
  end

  def links
    return @metadata.links if Bridgetown.env.development?

    @metadata.links.select { |_name, url| url }
  end
end
