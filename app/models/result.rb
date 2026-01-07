# == Schema Information
#
# Table name: results
#
#  id             :integer          not null, primary key
#  position       :integer
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  participant_id :integer          not null
#  race_id        :integer          not null
#
# Indexes
#
#  index_results_on_participant_id  (participant_id)
#  index_results_on_race_id         (race_id)
#
# Foreign Keys
#
#  participant_id  (participant_id => participants.id)
#  race_id         (race_id => races.id)
#
class Result < ApplicationRecord
  belongs_to :race
  belongs_to :participant

  validate :positions_without_gaps

  private

  def positions_without_gaps
    return if position.nil?

    all_positions = race.results.where.not(id: id).pluck(:position).compact

    all_positions << position
    all_positions.sort!

    return if all_positions.empty?

    expected_position = 1
    all_positions.group_by(&:itself).each do |pos, group|
      if pos != expected_position
        errors.add(:position, "Final places must be entered without gaps (expected #{expected_position}, got #{pos})")
        break
      end
      expected_position += group.size
    end
  end
end
