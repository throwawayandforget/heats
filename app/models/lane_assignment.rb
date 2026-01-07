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
class LaneAssignment < ApplicationRecord
  belongs_to :race
  belongs_to :participant

  validates :lane_number,
    uniqueness: {
      scope: :race_id,
      message: "Different participants cannot be assigned to the same lane.",
      allow_nil: true
    }

  validates :participant_id,
    uniqueness: {
      scope: :race_id,
      message: "The same student cannot be assigned to more than one lane in the same race."
    }
end
