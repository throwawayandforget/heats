class CreateLaneAssignments < ActiveRecord::Migration[8.1]
  def change
    create_table :lane_assignments do |t|
      t.references :race, null: false, foreign_key: true
      t.references :participant, null: false, foreign_key: true
      t.integer :lane_number

      t.timestamps
    end

    add_index :lane_assignments, [ :race_id, :participant_id ], unique: true, name: "index_participant_per_race"
    add_index :lane_assignments, [ :race_id, :lane_number ], unique: true, name: "index_lane_per_race"
  end
end
