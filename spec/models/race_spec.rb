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
  let(:lane1) { build(:lane_assignment, participant: build(:participant)) }
  let(:lane2) { build(:lane_assignment, participant: build(:participant)) }

  it "is invalid with less than 2 participants" do
    race = build(:race)
    race.lane_assignments << lane1
    expect(race).not_to be_valid
  end

  it "is valid if there are 2 or more participants" do
    race = build(:race)
    race.lane_assignments << lane1
    race.lane_assignments << lane2
    expect(race).to be_valid
  end
end
