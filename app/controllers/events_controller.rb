class EventsController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_event, only: [ :show, :edit, :update, :destroy ]
  before_action :authorize_user!, only: [ :edit, :update, :destroy ]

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

  def edit
    @users = User.where.not(id: current_user.id)
  end

  def update
    if @event.update(event_params)
      handle_invitations
      redirect_to @event, notice: "Event updated!"
    else
      @users = User.where.not(id: current_user.id)
      render :edit
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted."
  end

private

  def event_params
    params.require(:event).permit(:title, :location, :date, :private)
  end


  def set_event
    @event = Event.find(params[:id])
  end

  def authorize_user!
    redirect_to events_path, alert: "Not authorized" unless @event.creator == current_user
  end

  def handle_invitations
    return unless params[:event][:user_ids_to_invite].present?

    params[:event][:user_ids_to_invite].reject(&:blank?).each do |user_id|
      EventInvitation.find_or_create_by(event: @event, user_id: user_id, status: "pending")
    end
  end
end
