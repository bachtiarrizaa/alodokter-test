require "test_helper"

class ChatTest < ActionDispatch::IntegrationTest
  test "I2: choosing a doctor opens a chat with that doctor" do
    get root_path
    assert_select "form[action=?]", doctor_consultations_path(doctors(:bima))

    open_chat_with doctors(:bima)
    assert_response :success
    assert_select "h1", text: "Dr. Bima Test"
  end

  test "I3: shows the message and reply, and an error for a blank message" do
    open_chat_with doctors(:lina)
    consultation = Consultation.last

    post consultation_messages_path(consultation), params: { message: { body: "Hello doctor" } }
    follow_redirect!
    assert_select "ol li p", count: 2
    assert_select "ol li:first-child p", text: "Hello doctor"
    assert_select "ol li:last-child p", text: Consultations::SendMessage::REPLY

    post consultation_messages_path(consultation), params: { message: { body: "   " } }
    assert_response :unprocessable_entity
    assert_select "[role=alert]", text: "Message can't be blank"
    assert_select ".field_with_errors", count: 0
    assert_select "ol li p", count: 2
  end

  test "message text is escaped" do
    open_chat_with doctors(:lina)
    post consultation_messages_path(Consultation.last), params: { message: { body: "<script>alert(1)</script>" } }
    follow_redirect!

    assert_select "ol script", count: 0
    assert_select "ol li:first-child p", text: "<script>alert(1)</script>"
  end

  test "I4: an ended consultation keeps its history and rejects new messages" do
    open_chat_with doctors(:lina)
    consultation = Consultation.last
    post consultation_messages_path(consultation), params: { message: { body: "Hello doctor" } }

    patch finish_consultation_path(consultation)
    follow_redirect!
    assert_select "[role=status]", text: "This consultation has ended."
    assert_select "ol li p", count: 2
    assert_select "form", count: 0

    assert_no_difference "Message.count" do
      post consultation_messages_path(consultation), params: { message: { body: "One more" } }
    end
    assert_response :unprocessable_entity
    assert_select "[role=status]", text: "This consultation has ended."
  end

  test "I5: the same doctor resumes the active chat, or starts a new one after it ended" do
    open_chat_with doctors(:lina)
    first = Consultation.last

    assert_no_difference("Consultation.count") { open_chat_with doctors(:lina) }
    assert_equal consultation_path(first), path

    patch finish_consultation_path(first)
    assert_difference("Consultation.count", 1) { open_chat_with doctors(:lina) }

    get consultation_path(first)
    assert_response :success
  end

  test "I6: another browser cannot open, message, or finish the consultation" do
    open_chat_with doctors(:lina)
    consultation = Consultation.last

    open_session do |other|
      other.get consultation_path(consultation)
      other.assert_response :not_found
      other.post consultation_messages_path(consultation), params: { message: { body: "Hi" } }
      other.assert_response :not_found
      other.patch finish_consultation_path(consultation)
      other.assert_response :not_found
    end
    assert_not consultation.reload.ended?
  end

  private
    def open_chat_with(doctor)
      post doctor_consultations_path(doctor)
      follow_redirect!
    end
end
