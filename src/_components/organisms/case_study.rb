# A whole case study, described in the front matter of its page.
class Organisms::CaseStudy < Bridgetown::Component
  include PublishedUrl

  def initialize(study:)
    @study = study.data
    @ink = @study.ink.to_sym
    @site = study.site
  end
end
