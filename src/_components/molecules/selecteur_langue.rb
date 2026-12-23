# Ne s’affiche que si la page existe dans plusieurs langues.
class Molecules::SelecteurLangue < Bridgetown::Component
  def initialize(page:)
    @langue_courante = page.data.locale
    @versions = page.all_locales
  end

  def render?
    @versions.size > 1
  end
end
