class Message < ApplicationRecord
  belongs_to :consultation

  enum :sender, { user: "user", doctor: "doctor" }, prefix: :from, validate: true

  validates :body, presence: true
end
