# One step of the work history: dates, title, place and a short text.
class Molecules::Experience < Bridgetown::Component
  def initialize(experience:)
    @experience = experience
  end
end
