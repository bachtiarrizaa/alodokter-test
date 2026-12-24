class Consultation < ApplicationRecord
  belongs_to :doctor
  has_many :messages, -> { order(:id) }

  scope :active, -> { where(ended_at: nil) }

  before_validation :start_activity, on: :create

  private
    def start_activity
      self.last_activity_at ||= Time.current
    end
end
