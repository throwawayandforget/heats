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
  include Race::LaneManagement

  has_many :lane_assignments, dependent: :destroy
  has_many :participants, through: :lane_assignments
  has_many :results, dependent: :destroy

  accepts_nested_attributes_for :lane_assignments, reject_if: :all_blank, allow_destroy: true

  validate :at_least_two_participants

  private

  def at_least_two_participants
    total_assignments = lane_assignments.reject(&:marked_for_destruction?).count

    if total_assignments < 2
      errors.add(:base, "Race must have at least 2 participants")
    end
  end
end
