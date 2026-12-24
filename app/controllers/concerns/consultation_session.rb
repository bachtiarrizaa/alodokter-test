# Remembers which consultations belong to this browser, since there is no login.
module ConsultationSession
  extend ActiveSupport::Concern

  MAX_REMEMBERED = 20

  private
    def own_consultations
      Consultation.where(id: session[:consultation_ids])
    end

    def remember_consultation(consultation)
      ids = Array(session[:consultation_ids]) - [ consultation.id ]
      session[:consultation_ids] = (ids + [ consultation.id ]).last(MAX_REMEMBERED)
    end
end
