class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  # Users attending this event
  has_many :event_attendances, foreign_key: :event_id
  has_many :attendees, through: :event_attendances, source: :user

  # Class methods to get past and upcoming events
  def self.past
    where("date < ?", Time.current).order(date: :desc)
  end

  def self.upcoming
    where("date >= ?", Time.current).order(date: :asc)
  end
end
