# Yellow for articles about AI, cyan for all others.
module ArticleInk
  def ink
    @article.data.category.start_with?("IA") ? :yellow : :cyan
  end
end
