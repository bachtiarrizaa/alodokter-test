class Consultation < ApplicationRecord
  # A consultation ends when the user sends nothing for this long.
  TIMEOUT = 10.minutes

  belongs_to :doctor
  has_many :messages, -> { order(:id) }

  scope :active, -> { where(ended_at: nil).where("last_activity_at > ?", TIMEOUT.ago) }

  before_validation :start_activity, on: :create

  def ended?
    ended_at.present? || last_activity_at <= TIMEOUT.ago
  end

  private
    def start_activity
      self.last_activity_at ||= Time.current
    end
end
