class EventInvitationsController < ApplicationController
  before_action :authenticate_user!

  # Accept invitation
  def create
    invitation = EventInvitation.find_by(event_id: params[:event_id], user: current_user)
    if invitation && invitation.status == "pending"
      invitation.update(status: "accepted")
      invitation.event.attendees << current_user unless invitation.event.attendees.include?(current_user)
    end
    redirect_to event_path(params[:event_id]), notice: "Invitation accepted."
  end

  # Decline invitation
  def destroy
    invitation = EventInvitation.find_by(event_id: params[:event_id], user: current_user)
    invitation.update(status: "declined") if invitation
    redirect_to event_path(params[:event_id]), notice: "Invitation declined."
  end
end
