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
    assert_select "ol li p", count: 2
  end

  test "message text is escaped" do
    open_chat_with doctors(:lina)
    post consultation_messages_path(Consultation.last), params: { message: { body: "<script>alert(1)</script>" } }
    follow_redirect!

    assert_select "ol script", count: 0
    assert_select "ol li:first-child p", text: "<script>alert(1)</script>"
  end

  private
    def open_chat_with(doctor)
      post doctor_consultations_path(doctor)
      follow_redirect!
    end
end
