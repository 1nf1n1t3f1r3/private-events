class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

   validates :username, presence: true, uniqueness: true

  # Creating
  has_many :created_events, class_name: "Event", foreign_key: "creator_id"

  # Events the user is attending
  has_many :event_attendances, foreign_key: :user_id
  has_many :attended_events, through: :event_attendances, source: :event

  # Events (Private) the user is invited to
  has_many :event_invitations
  has_many :invited_events, through: :event_invitations, source: :event
end
