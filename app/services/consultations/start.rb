module Consultations
  # Resumes the visitor's active consultation with a doctor, or creates one.
  class Start
    def self.call(doctor:, consultations:)
      consultations.active.where(doctor: doctor).last || Consultation.create!(doctor: doctor)
    end
  end
end
