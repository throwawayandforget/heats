class RacesController < ApplicationController
  before_action :set_race, only: [ :show, :edit, :update, :destroy ]
  before_action :set_participants, only: [ :new, :create ]

  def index
    @races = Race.includes(:lane_assignments, :participants, :results).all.order(created_at: :desc)
  end

  def show
    @lane_assignments = @race.lane_assignments.includes(:participant).order(:lane_number)
    @results = @race.results.includes(:participant).order(:position)
  end

  def new
    @race = Race.new
    2.times { @race.lane_assignments.build }
  end

  def create
    @race = Race.new(race_params)

    if @race.save
      redirect_to @race, notice: "Race created successfully with #{@race.lane_assignments.count} students assigned."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @race.update(race_params)
      redirect_to @race, notice: "Race updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @race.destroy
    redirect_to races_path, notice: "Race deleted successfully."
  end

  private

  def set_race
    @race = Race.find(params[:id])
  end

  def set_participants
    @participants = Participant.all.order(:name)
  end

  def race_params
    params.require(:race).permit(
      :name,
      :distance_meters,
      lane_assignments_attributes: [ :id, :participant_id, :lane_number, :_destroy ]
    )
  end
end
