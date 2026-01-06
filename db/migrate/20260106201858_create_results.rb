class CreateResults < ActiveRecord::Migration[8.1]
  def change
    create_table :results do |t|
      t.references :race, null: false, foreign_key: true
      t.references :participant, null: false, foreign_key: true
      t.integer :position

      t.timestamps
    end
  end
end
