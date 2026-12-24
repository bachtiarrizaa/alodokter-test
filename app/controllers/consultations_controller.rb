class ConsultationsController < ApplicationController
  include ConsultationSession

  def create
    doctor = Doctor.find(params[:doctor_id])
    consultation = Consultations::Start.call(doctor: doctor, consultations: own_consultations)
    remember_consultation(consultation)

    redirect_to consultation, status: :see_other
  end

  def show
    @consultation = own_consultations.find(params[:id])
    @message = Message.new
  end

  def finish
    consultation = own_consultations.find(params[:id])
    Consultations::Finish.call(consultation: consultation)

    redirect_to consultation, status: :see_other
  end
end
