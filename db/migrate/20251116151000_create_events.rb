class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.references :episode, null: false, foreign_key: true
      t.integer :kind, null: false
      t.text :description, null: false
      t.string :performed_by, null: false
      t.datetime :performed_at, null: false

      t.timestamps
    end

    add_index :events, :kind
    add_index :events, :performed_at
  end
end
