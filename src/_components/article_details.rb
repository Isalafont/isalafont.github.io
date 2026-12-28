# Details shown both on an article and in the lists of articles
module ArticleDetails
  WORDS_PER_MINUTE = 200
  LABEL_INKS = { "Agents" => :magenta, "Produit" => :magenta, "Projet perso" => :magenta, "Fun" => :cyan }.freeze

  # Yellow for articles about AI, cyan for all others
  def ink
    @article.data.category.start_with?("IA") ? :yellow : :cyan
  end

  # The category comes first, followed by the article's own labels, each with its ink
  def tags
    { @article.data.category => ink, **@article.data.labels.to_a.to_h { |label| [label, LABEL_INKS.fetch(label)] } }
  end

  # In minutes, counted on the Markdown text without the addresses of its links
  def reading_time
    text = @article.untransformed_content || @article.content
    words = text.gsub(/\]\([^)]*\)/, "]").scan(/[[:alnum:]’'-]+/).size
    (words / WORDS_PER_MINUTE.to_f).ceil
  end
end
