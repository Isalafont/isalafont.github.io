# Renders a link styled as a button when given a URL, a real button otherwise.
class Atoms::Button < Bridgetown::Component
  VARIANTS = %i[primary accent secondary inverse].freeze
  SIZES = { standard: "ui-button", large: "ui-button-large" }.freeze

  def initialize(text:, url: nil, variant: :primary, size: :standard, type: :button)
    raise ArgumentError, "unknown button variant: #{variant}" unless VARIANTS.include?(variant)

    @text = text
    @url = url
    @type = type
    @classes = "button button--#{variant} button--#{size} #{SIZES.fetch(size)}"
  end
end
