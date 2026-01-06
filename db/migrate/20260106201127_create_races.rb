class CreateRaces < ActiveRecord::Migration[8.1]
  def change
    create_table :races do |t|
      t.string :name
      t.integer :distance_meters

      t.timestamps
    end
  end
end
