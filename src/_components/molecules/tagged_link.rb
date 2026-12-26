# Link to an article or a case study, after the tag it has in the lists and on the cards.
class Molecules::TaggedLink < Bridgetown::Component
  include ArticleDetails

  def initialize(page:)
    @page = page
    @article = page
  end

  def tag
    return @page.data.category if @page.data.category

    t("case_studies.#{@page.data.project}.tag") if @page.data.project
  end

  def ink
    @page.data.tag_ink&.to_sym || super
  end
end
