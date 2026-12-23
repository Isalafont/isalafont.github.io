# A question heard on a project, the answer given and its outcome. The answer and the outcome may contain Markdown links.
class Molecules::Situation < Bridgetown::Component
  def initialize(situation:, ink:)
    @situation = situation
    @ink = ink
  end
end
