class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"

  # Users attending this event
  has_many :event_attendances, foreign_key: :event_id, dependent: :destroy
  has_many :attendees, through: :event_attendances, source: :user

  # Scope for public events
  scope :public_events, -> { where(private: false) }

  # Invitees for this event
  has_many :event_invitations, dependent: :destroy
  has_many :invited_users, through: :event_invitations, source: :user

  # Scopes for past and upcoming events
  scope :past, -> { where("date < ?", Time.current).order(date: :desc) }
  scope :upcoming, -> { where("date >= ?", Time.current).order(date: :asc) }
end
