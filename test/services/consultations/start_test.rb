require "test_helper"

class Consultations::StartTest < ActiveSupport::TestCase
  setup { @consultation = consultations(:active) }

  test "U10: resumes an active consultation" do
    assert_equal @consultation, start
  end

  test "U10: creates a new consultation after the previous one ended" do
    @consultation.update!(ended_at: Time.current)
    assert_not_equal @consultation, start
  end

  test "U10: creates a new consultation after the previous one timed out" do
    @consultation.update!(last_activity_at: 11.minutes.ago)
    assert_not_equal @consultation, start
  end

  test "ignores consultations that belong to someone else" do
    assert_not_equal @consultation, start(consultations: Consultation.none)
  end

  private
    def start(consultations: Consultation.all)
      Consultations::Start.call(doctor: doctors(:lina), consultations: consultations)
    end
end
