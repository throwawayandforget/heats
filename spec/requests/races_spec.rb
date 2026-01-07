require 'rails_helper'

RSpec.describe "Races", type: :request do
  let(:race) { create(:race, :skip_validate) }

  describe "GET /races" do
    it "returns http success" do
      get races_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /races/:id" do
    it "returns http success" do
      get race_path(race)
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /races/new" do
    it "returns http success" do
      get new_race_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /races" do
    it "creates race with nested lane assignments" do
      participants = create_list(:participant, 2)
      lane_assignments_attributes = {
        "0" => { participant_id: participants[0].id, lane_number: 1 },
        "1" => { participant_id: participants[1].id, lane_number: 2 }
      }

      expect {
        post races_path, params: {
          race: {
            name: "100m Sprint",
            distance_meters: 100,
            lane_assignments_attributes: lane_assignments_attributes
          }
        }
      }.to change(Race, :count).by(1).and change(LaneAssignment, :count).by(2)

      expect(response).to redirect_to(race_path(Race.last))
    end

    it "does not create race without lane assignments due to validation" do
      expect {
        post races_path, params: { race: { name: "100m Sprint", distance_meters: 100 } }
      }.not_to change(Race, :count)

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "GET /races/:id/edit" do
    it "returns http success" do
      get edit_race_path(race)
      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /races/:id" do
    it "updates the race" do
      race_with_lanes = create(:race, :skip_validate)
      participants = create_list(:participant, 2)
      create(:lane_assignment, race: race_with_lanes, participant: participants[0], lane_number: 1)
      create(:lane_assignment, race: race_with_lanes, participant: participants[1], lane_number: 2)

      patch race_path(race_with_lanes), params: { race: { name: "Updated Name" } }
      expect(race_with_lanes.reload.name).to eq("Updated Name")
      expect(response).to redirect_to(race_path(race_with_lanes))
    end
  end

  describe "DELETE /races/:id" do
    it "deletes the race" do
      race_to_delete = create(:race, :skip_validate)
      expect {
        delete race_path(race_to_delete)
      }.to change(Race, :count).by(-1)

      expect(response).to redirect_to(races_path)
    end
  end
end
