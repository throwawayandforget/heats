require 'rails_helper'

RSpec.describe "Participants", type: :request do
  describe "GET /participants" do
    it "returns http success" do
      get participants_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /participants/new" do
    it "returns http success" do
      get new_participant_path
      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /participants" do
    it "creates a new participant" do
      expect {
        post participants_path, params: { participant: { name: "John Doe" } }
      }.to change(Participant, :count).by(1)

      expect(response).to redirect_to(participants_path)
    end
  end
end
