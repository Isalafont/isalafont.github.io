# Options : https://www.bridgetownrb.com/docs/configuration/options
Bridgetown.configure do
  template_engine "erb"

  # Affiche en développement les pages marquées « published: false »
  unpublished Bridgetown.env.development?
end
