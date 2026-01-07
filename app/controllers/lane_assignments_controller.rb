class LaneAssignmentsController < ApplicationController
  before_action :set_race, only: [ :new, :create ]
  before_action :set_lane_assignment, only: [ :destroy ]
  before_action :load_available_participants, only: [ :new, :create ]

  def new
    @lane_assignment = @race.lane_assignments.build
  end

  def create
    @lane_assignment = @race.lane_assignments.find_or_initialize_by(
      participant_id: lane_assignment_params[:participant_id]
    )

    if @lane_assignment.update(lane_number: lane_assignment_params[:lane_number])
      redirect_to new_race_lane_assignment_path(@race), notice: "Participant assigned to lane #{@lane_assignment.lane_number}."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    race = @lane_assignment.race
    if @lane_assignment.update(lane_number: nil)
      redirect_to new_race_lane_assignment_path(race), notice: "Lane assignment cleared. Participant can be reassigned."
    else
      redirect_to new_race_lane_assignment_path(race), alert: "Failed to clear lane assignment."
    end
  end

  private

  def set_race
    @race = Race.find(params[:race_id])
  end

  def set_lane_assignment
    @lane_assignment = LaneAssignment.find(params[:id])
  end

  def load_available_participants
    @available_participants = @race.participants_without_lanes
  end

  def lane_assignment_params
    params.require(:lane_assignment).permit(:participant_id, :lane_number)
  end
end
