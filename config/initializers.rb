# Options : https://www.bridgetownrb.com/docs/configuration/options
Bridgetown.configure do
  template_engine "erb"

  # L’anglais reste réservé au développement tant qu’il n’est pas traduit
  available_locales Bridgetown.env.development? ? [:fr, :en] : [:fr]
  default_locale :fr
  prefix_default_locale false

  # Affiche en développement les pages marquées « published: false »
  unpublished Bridgetown.env.development?
end
