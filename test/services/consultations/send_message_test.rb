require "test_helper"

class Consultations::SendMessageTest < ActiveSupport::TestCase
  setup { @consultation = consultations(:active) }

  test "U5: saves the user's message, then one doctor reply" do
    message = Consultations::SendMessage.call(consultation: @consultation, body: "Hello doctor")

    assert message.persisted?
    assert_equal [ [ "user", "Hello doctor" ], [ "doctor", Consultations::SendMessage::REPLY ] ],
      @consultation.messages.reload.pluck(:sender, :body)
  end

  test "U6: an invalid message is not saved and gets no reply" do
    assert_no_difference "Message.count" do
      message = Consultations::SendMessage.call(consultation: @consultation, body: "   ")

      assert_not message.persisted?
      assert message.errors[:body].any?
    end
  end
end
