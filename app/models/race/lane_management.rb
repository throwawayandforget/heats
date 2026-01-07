module Race::LaneManagement
  extend ActiveSupport::Concern

  def assigned_lanes
    lane_assignments.where.not(lane_number: nil)
  end

  def unassigned_lanes
    lane_assignments.where(lane_number: nil)
  end

  def participants_without_lanes
    unassigned_lanes.includes(:participant).map(&:participant)
  end

  def next_lane
    (assigned_lanes.maximum(:lane_number) || 0) + 1
  end
end
