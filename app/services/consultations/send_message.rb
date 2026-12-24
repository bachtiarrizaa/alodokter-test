module Consultations
  # Saves the user's message together with the doctor's automatic reply.
  # Returns the user's message; check its errors to see whether it was saved.
  class SendMessage
    REPLY = "Thank you for your message. Could you tell me more about your symptoms?"

    def self.call(consultation:, body:)
      consultation.with_lock do
        message = Message.new(consultation_id: consultation.id, sender: :user, body: body)

        if consultation.ended?
          message.errors.add(:base, "This consultation has ended.")
        elsif message.save
          consultation.messages.create!(sender: :doctor, body: REPLY)
          consultation.update!(last_activity_at: message.created_at)
        end

        message
      end
    end
  end
end
