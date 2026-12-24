class Doctor < ApplicationRecord
  has_many :consultations

  validates :name, :specialty, presence: true

  # A blank specialty means "no filter", so every doctor is returned.
  scope :with_specialty, ->(specialty) { where(specialty: specialty) if specialty.present? }

  def self.specialties
    distinct.order(:specialty).pluck(:specialty)
  end

  # "Dr. Lina Demo" => "LD"
  def initials
    name.delete_prefix("Dr. ").split.first(2).map(&:first).join.upcase
  end
end
