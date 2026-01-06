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
end
