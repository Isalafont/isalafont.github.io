# Photo with an offset block of ink. Without a file, its expected format only shows in development.
class Molecules::Photo < Bridgetown::Component
  INKS = %i[cyan magenta yellow].freeze

  def initialize(photo:, width:, height:, ink:)
    raise ArgumentError, "unknown photo ink: #{ink}" unless INKS.include?(ink)

    @photo = photo
    @width = width
    @height = height
    @ink = ink
  end

  def render?
    @photo.src || Bridgetown.env.development?
  end
end
