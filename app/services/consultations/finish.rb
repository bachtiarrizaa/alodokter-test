module Consultations
  # Ends a consultation. Finishing one that has already ended changes nothing.
  class Finish
    def self.call(consultation:)
      consultation.with_lock do
        consultation.update!(ended_at: Time.current) unless consultation.ended?
      end
    end
  end
end
