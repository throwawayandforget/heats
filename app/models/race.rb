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
  has_many :lane_assignments, dependent: :destroy
  has_many :participants, through: :lane_assignments
  has_many :results, dependent: :destroy

  accepts_nested_attributes_for :lane_assignments, allow_destroy: true, reject_if: :all_blank

  validate :at_least_two_participants
  validate :no_duplicate_lane_numbers
  validate :no_duplicate_participants

  private

  def at_least_two_participants
    if lane_assignments.reject(&:marked_for_destruction?).size < 2
      errors.add(:base, "Race must have at least 2 participants")
    end
  end

  def no_duplicate_lane_numbers
    lane_numbers = active_assignments.map(&:lane_number).compact

    duplicates = lane_numbers.select { |n| lane_numbers.count(n) > 1 }.uniq
    if duplicates.any?
      errors.add(:base, "Different participants cannot be assigned to the same lane.")
    end
  end

  def no_duplicate_participants
    participant_ids = active_assignments.map(&:participant_id).compact

    duplicates = participant_ids.select { |id| participant_ids.count(id) > 1 }.uniq
    if duplicates.any?
      errors.add(:base, "The same student cannot be assigned to more than one lane in the same race.")
    end
  end

  def active_assignments
    lane_assignments.reject(&:marked_for_destruction?)
  end
end
