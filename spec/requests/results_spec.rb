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
end
