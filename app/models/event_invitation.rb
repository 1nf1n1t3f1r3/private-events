class EventInvitation < ApplicationRecord
  belongs_to :event
  belongs_to :user

  validates :status, inclusion: { in: %w[pending accepted declined] }
end
