# Only rendered when the page exists in several languages.
class Molecules::LanguageSwitcher < Bridgetown::Component
  def initialize(page:)
    @current_locale = page.data.locale
    @versions = page.all_locales
  end

  def render?
    @versions.size > 1
  end
end
