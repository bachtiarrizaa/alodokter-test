require "test_helper"

class ConsultationTest < ActiveSupport::TestCase
  test "U8: is active just before 10 minutes and ended at exactly 10 minutes" do
    freeze_time
    consultation = consultations(:active)
    consultation.update!(last_activity_at: Time.current)

    travel 10.minutes - 1.second
    assert_not consultation.ended?
    assert_includes Consultation.active, consultation

    travel 1.second
    assert consultation.ended?
    assert_not_includes Consultation.active, consultation
  end
end
