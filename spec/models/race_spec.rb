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
  let(:lane1) { build(:lane_assignment, participant: participant1, lane_number: 1) }
  let(:lane2) { build(:lane_assignment, participant: participant2, lane_number: 2) }

  context "minimum participants validation" do
    it "is invalid with less than 2 participants" do
      race = build(:race)
      race.lane_assignments << lane1
      expect(race).not_to be_valid
      expect(race.errors[:base]).to include("Race must have at least 2 participants")
    end

    it "is valid if there are 2 or more participants" do
      race = build(:race)
      race.lane_assignments << lane1
      race.lane_assignments << lane2
      expect(race).to be_valid
    end
  end

  context "duplicate lane numbers validation" do
    it "is invalid when multiple participants assigned to same lane via nested attributes" do
      race = build(:race)
      race.lane_assignments.build(participant: participant1, lane_number: 1)
      race.lane_assignments.build(participant: participant2, lane_number: 1)

      expect(race).not_to be_valid
    end
  end

  context "duplicate participants validation" do
    it "is invalid when same participant assigned to multiple lanes via nested attributes" do
      race = build(:race)
      race.lane_assignments.build(participant: participant1, lane_number: 1)
      race.lane_assignments.build(participant: participant1, lane_number: 2)

      expect(race).not_to be_valid
    end
  end
end
