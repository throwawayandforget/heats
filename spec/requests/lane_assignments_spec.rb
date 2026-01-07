require 'rails_helper'

RSpec.describe "LaneAssignments", type: :request do
  let(:race) { create(:race, :skip_validate) }
  let(:participant1) { create(:participant) }
  let(:participant2) { create(:participant) }

  describe "GET /races/:race_id/lane_assignments/new" do
    it "returns http success" do
      get new_race_lane_assignment_path(race)
      expect(response).to have_http_status(:success)
    end

    it "shows participants without lane numbers assigned" do
      race.lane_assignments.create!(participant: participant1, lane_number: nil)
      race.lane_assignments.create!(participant: participant2, lane_number: nil)

      get new_race_lane_assignment_path(race)
      expect(response.body).to include(participant1.name)
      expect(response.body).to include(participant2.name)
    end
  end

  describe "POST /races/:race_id/lane_assignments" do
    it "updates existing lane assignment with nil lane_number" do
      existing_assignment = race.lane_assignments.create!(participant: participant1, lane_number: nil)

      expect {
        post race_lane_assignments_path(race), params: {
          lane_assignment: { participant_id: participant1.id, lane_number: 1 }
        }
      }.not_to change(LaneAssignment, :count)

      existing_assignment.reload
      expect(existing_assignment.lane_number).to eq(1)
      expect(response).to redirect_to(new_race_lane_assignment_path(race))
      expect(flash[:notice]).to include("Participant assigned to lane 1")
    end

    it "creates new lane assignment when participant not in race yet" do
      expect {
        post race_lane_assignments_path(race), params: {
          lane_assignment: { participant_id: participant1.id, lane_number: 1 }
        }
      }.to change(LaneAssignment, :count).by(1)

      expect(response).to redirect_to(new_race_lane_assignment_path(race))
      expect(flash[:notice]).to include("Participant assigned to lane 1")
    end

    it "renders errors when validation fails (duplicate lane)" do
      race.lane_assignments.create!(participant: participant1, lane_number: 1)
      race.lane_assignments.create!(participant: participant2, lane_number: nil)

      expect {
        post race_lane_assignments_path(race), params: {
          lane_assignment: { participant_id: participant2.id, lane_number: 1 }
        }
      }.not_to change { race.lane_assignments.where.not(lane_number: nil).count }

      expect(response).to have_http_status(:unprocessable_entity)
      expect(response.body).to include("Different participants cannot be assigned to the same lane")
    end
  end

  describe "DELETE /lane_assignments/:id" do
    it "clears the lane number instead of deleting the record" do
      assignment = race.lane_assignments.create!(participant: participant1, lane_number: 1)

      expect {
        delete lane_assignment_path(assignment)
      }.not_to change(LaneAssignment, :count)

      assignment.reload
      expect(assignment.lane_number).to be_nil
      expect(response).to redirect_to(new_race_lane_assignment_path(race))
      expect(flash[:notice]).to include("Lane assignment cleared")
    end
  end
end
