class EpisodesController < ApplicationController
  before_action :set_episode, only: [:show]

  def index
    @episodes = Episode.active.includes(:patient)
    
    if params[:search].present?
      @episodes = @episodes.joins(:patient).where(
        "patients.document = :search",
        search: params[:search]
      )
    end
    
    @episodes = @episodes.order(admitted_at: :desc)
  end

  def new
    @patient = Patient.find(params[:patient_id])
    @episode = @patient.episodes.build
  end

  def create
    @patient = Patient.find(params[:patient_id])
    @episode = @patient.episodes.build(episode_params)
    @episode.admitted_at = Time.current

    if @episode.save
      redirect_to @episode, notice: t('messages.created', resource: Episode.model_name.human)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @events = @episode.events.order(performed_at: :asc)
  end

  private

  def set_episode
    @episode = Episode.find(params[:id])
  end

  def episode_params
    params.require(:episode).permit(:chief_complaint, :triage_level, :unit)
  end
end
