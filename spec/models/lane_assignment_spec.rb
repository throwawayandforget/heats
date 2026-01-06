# == Schema Information
#
# Table name: lane_assignments
#
#  id             :integer          not null, primary key
#  lane_number    :integer
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  participant_id :integer          not null
#  race_id        :integer          not null
#
# Indexes
#
#  index_lane_assignments_on_participant_id  (participant_id)
#  index_lane_assignments_on_race_id         (race_id)
#  index_lane_per_race                       (race_id,lane_number) UNIQUE
#  index_participant_per_race                (race_id,participant_id) UNIQUE
#
# Foreign Keys
#
#  participant_id  (participant_id => participants.id)
#  race_id         (race_id => races.id)
#
require 'rails_helper'

RSpec.describe LaneAssignment, type: :model do
  let(:race) { create(:race, :skip_validate) }
  let(:students) { create_list(:participant, 2) }

  context "participants assigned to the same lane" do
    before { create(:lane_assignment, :same_lane, participant: students.first, race: race) }

    it "should be invalid" do
      lane = build(:lane_assignment, :same_lane, participant: students.last, race: race)
      expect(lane).not_to be_valid
    end

    it "should raise an error" do
      expect { create(:lane_assignment, :same_lane, participant: students.last, race: race) }.to raise_error(ActiveRecord::RecordInvalid)
    end
  end
end
