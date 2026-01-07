class ParticipantsController < ApplicationController
  def index
    @participants = Participant.all.order(:name)
  end

  def new
    @participant = Participant.new
  end

  def create
    @participant = Participant.new(participant_params)

    if @participant.save
      redirect_to participants_path, notice: "Participant added successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def participant_params
    params.require(:participant).permit(:name)
  end
end
