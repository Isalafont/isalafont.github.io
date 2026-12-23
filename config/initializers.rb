# Options: https://www.bridgetownrb.com/docs/configuration/options
Bridgetown.configure do
  template_engine "erb"
  url "https://isalafont.github.io"

  # English stays in development only until it is translated
  available_locales Bridgetown.env.development? ? [:fr, :en] : [:fr]
  default_locale :fr
  prefix_default_locale false

  collections do
    posts do
      permalink "/blog/:slug/"
    end
  end

  # Shows pages marked "published: false" in development
  unpublished Bridgetown.env.development?
end
