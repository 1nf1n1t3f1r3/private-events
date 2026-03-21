class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  # Users attending this event
  has_many :event_attendances, foreign_key: :event_id
  has_many :attendees, through: :event_attendances, source: :user
end
