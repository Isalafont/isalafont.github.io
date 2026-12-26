# A question heard on a project, the answer given and its outcome. The answer and the outcome may contain Markdown links.
# The outcome is optional. So are the details, under their own heading, for technical readers.
class Molecules::Situation < Bridgetown::Component
  def initialize(situation:, ink:)
    @situation = situation
    @ink = ink
  end
end
