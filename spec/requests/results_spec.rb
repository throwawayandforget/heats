require 'rails_helper'

RSpec.describe "Results", type: :request do
  let(:race) { create(:race, :skip_validate) }
  let(:participant) { create(:participant) }
  let!(:lane_assignment) { create(:lane_assignment, race: race, participant: participant) }

  describe "GET /races/:race_id/results/new" do
    it "returns http success" do
      get new_race_result_path(race)
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /races/:race_id/results" do
    it "creates a new result" do
      expect {
        post race_results_path(race), params: {
          result: { participant_id: participant.id, position: 1 }
        }
      }.to change(Result, :count).by(1)

      expect(response).to have_http_status(:redirect)
    end
  end

  describe "GET /results/:id/edit" do
    let(:result) { create(:result, race: race, participant: participant, position: 1) }

    it "returns http success" do
      get edit_result_path(result)
      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /results/:id" do
    it "updates the result" do
      participant2 = create(:participant)
      create(:lane_assignment, race: race, participant: participant2, lane_number: 2)

      result1 = create(:result, race: race, participant: participant, position: 1)
      result2 = create(:result, race: race, participant: participant2, position: 2)

      # Update result2 to position 1 (creating a tie: 1, 1)
      patch result_path(result2), params: { result: { position: 1 } }
      expect(result2.reload.position).to eq(1)
      expect(response).to have_http_status(:redirect)
    end
  end
end
