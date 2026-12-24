class DoctorsController < ApplicationController
  def index
    @specialty = params[:specialty].to_s
    @specialties = Doctor.specialties
    @doctors = Doctor.with_specialty(@specialty).order(:name)
  end
end
