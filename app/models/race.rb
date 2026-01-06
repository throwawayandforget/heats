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
class Race < ApplicationRecord
  has_many :lane_assignments
  has_many :participants, through: :lane_assignments
  has_many :results

  accepts_nested_attributes_for :lane_assignments

  validate :at_least_two_participants

  private

  def at_least_two_participants
    if lane_assignments.size < 2
      errors.add(:base, "Race must have at least 2 participants")
    end
  end
end
