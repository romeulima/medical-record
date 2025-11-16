class CreateEpisodes < ActiveRecord::Migration[8.0]
  def change
    create_table :episodes do |t|
      t.references :patient, null: false, foreign_key: true
      t.text :chief_complaint, null: false
      t.integer :triage_level, null: false
      t.string :unit, null: false
      t.integer :status, null: false, default: 0
      t.datetime :admitted_at, null: false

      t.timestamps
    end

    add_index :episodes, :status
    add_index :episodes, :triage_level
    add_index :episodes, :admitted_at
  end
end
