class PatientsController < ApplicationController
  before_action :set_patient, only: [:show, :edit, :update]

  def index
    @patients = Patient.all.order(created_at: :desc)
  end

  def new
    @patient = Patient.new
  end

  def create
    @patient = Patient.new(patient_params)

    if @patient.save
      redirect_to @patient, notice: t('messages.created', resource: Patient.model_name.human)
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @episodes = @patient.episodes.order(admitted_at: :desc)
  end

  def edit
  end

  def update
    if @patient.update(patient_params)
      redirect_to @patient, notice: t('messages.updated', resource: Patient.model_name.human)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_patient
    @patient = Patient.find(params[:id])
  end

  def patient_params
    params.require(:patient).permit(:first_name, :last_name, :document, :birth_date, :phone)
  end
end
