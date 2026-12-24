class MessagesController < ApplicationController
  include ConsultationSession

  def create
    @consultation = own_consultations.find(params[:consultation_id])
    @message = Consultations::SendMessage.call(consultation: @consultation, body: message_params[:body])

    if @message.persisted?
      redirect_to @consultation, status: :see_other
    else
      render "consultations/show", status: :unprocessable_entity
    end
  end

  private
    def message_params
      params.expect(message: [ :body ])
    end
end
