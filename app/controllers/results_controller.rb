class ResultsController < ApplicationController
  before_action :set_race, only: [:new, :create]
  before_action :set_result, only: [:edit, :update]

  def new
    @participants_with_lanes = @race.lane_assignments.includes(:participant).order(:lane_number)
    @existing_results = @race.results.includes(:participant).order(:position)
  end

  def create
    @result = @race.results.build(result_params)

    if @result.save
      redirect_to new_race_result_path(@race), notice: "Position recorded for #{@result.participant.name}."
    else
      @participants_with_lanes = @race.lane_assignments.includes(:participant).order(:lane_number)
      @existing_results = @race.results.includes(:participant).order(:position)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @race = @result.race
  end

  def update
    if @result.update(result_params)
      redirect_to @result.race, notice: "Result updated successfully."
    else
      @race = @result.race
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_race
    @race = Race.find(params[:race_id])
  end

  def set_result
    @result = Result.find(params[:id])
  end

  def result_params
    params.require(:result).permit(:participant_id, :position)
  end
end
