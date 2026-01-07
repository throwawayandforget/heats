# == Schema Information
#
# Table name: races
#
#  id              :integer          not null, primary key
#  distance_meters :integer
#  name            :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
require 'rails_helper'

RSpec.describe Race, type: :model do
  let(:participant1) { create(:participant) }
  let(:participant2) { create(:participant) }

  describe "associations" do
    it "has many lane_assignments" do
      race = create(:race, :skip_validate)
      expect(race).to respond_to(:lane_assignments)
    end

    it "has many participants through lane_assignments" do
      race = create(:race, :skip_validate)
      expect(race).to respond_to(:participants)
    end

    it "has many results" do
      race = create(:race, :skip_validate)
      expect(race).to respond_to(:results)
    end
  end

  describe "minimum participants validation" do
    it "is invalid when creating without participants" do
      race = Race.new(name: "100m Sprint", distance_meters: 100)
      expect(race).not_to be_valid
      expect(race.errors[:base]).to include("Race must have at least 2 participants")
    end

    it "is invalid when creating with only 1 participant" do
      race = Race.new(
        name: "100m Sprint",
        distance_meters: 100,
        lane_assignments_attributes: [ { participant_id: participant1.id } ]
      )
      expect(race).not_to be_valid
      expect(race.errors[:base]).to include("Race must have at least 2 participants")
    end

    it "is valid when creating with 2 or more participants (without lane numbers)" do
      race = Race.new(
        name: "100m Sprint",
        distance_meters: 100,
        lane_assignments_attributes: [
          { participant_id: participant1.id },
          { participant_id: participant2.id }
        ]
      )
      expect(race).to be_valid
    end

    it "is valid when creating with 2 or more participants and lane numbers" do
      race = Race.new(
        name: "100m Sprint",
        distance_meters: 100,
        lane_assignments_attributes: [
          { participant_id: participant1.id, lane_number: 1 },
          { participant_id: participant2.id, lane_number: 2 }
        ]
      )
      expect(race).to be_valid
    end
  end
end
