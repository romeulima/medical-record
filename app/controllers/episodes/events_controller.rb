class Episodes::EventsController < ApplicationController
  before_action :set_episode

  def create
    @event = @episode.events.build(event_params)
    @event.performed_at = Time.current

    if @event.save
      # Update episode status based on event kind
      update_episode_status(@event)
      
      redirect_to @episode, notice: t('messages.created', resource: Event.model_name.human)
    else
      redirect_to @episode, alert: "#{t('messages.error')}: #{@event.errors.full_messages.join(', ')}"
    end
  end

  private

  def set_episode
    @episode = Episode.find(params[:episode_id])
  end

  def event_params
    params.require(:event).permit(:kind, :description, :performed_by)
  end

  def update_episode_status(event)
    case event.kind.to_sym
    when :triage
      @episode.in_care! if @episode.awaiting_triage?
    when :medical_consultation
      @episode.in_care! if @episode.awaiting_triage?
    when :exam_request
      @episode.awaiting_exam! if @episode.in_care?
    when :discharge
      @episode.discharged!
    end
  end
end
