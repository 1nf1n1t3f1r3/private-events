class EventsController < ApplicationController
  def index
       @upcoming_events = Event.upcoming
  @past_events = Event.past
  end

  def show
      @event = Event.find(params[:id])
  end

def new
  @event = current_user.created_events.build
    @users = User.where.not(id: current_user.id)
end

def create
  @event = current_user.created_events.build(event_params)

  if @event.save
    # Handle invitations
    if params[:event][:user_ids_to_invite].present?
      params[:event][:user_ids_to_invite].reject(&:blank?).each do |user_id|
        EventInvitation.create(event: @event, user_id: user_id, status: "pending")
      end
    end
    redirect_to @event, notice: "Event created!"
  else
    render :new
  end
end

private

def event_params
  params.require(:event).permit(:title, :location, :date)
end
end
