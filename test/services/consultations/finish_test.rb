require "test_helper"

class Consultations::FinishTest < ActiveSupport::TestCase
  test "U7: rejects new messages after finishing and keeps the history" do
    consultation = consultations(:active)
    Consultations::SendMessage.call(consultation: consultation, body: "Hello doctor")

    Consultations::Finish.call(consultation: consultation)
    assert consultation.ended?

    message = Consultations::SendMessage.call(consultation: consultation, body: "One more")
    assert_not message.persisted?
    assert_includes message.errors[:base], "This consultation has ended."
    assert_equal [ "Hello doctor", Consultations::SendMessage::REPLY ], consultation.messages.reload.pluck(:body)
  end
end
