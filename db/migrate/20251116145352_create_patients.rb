class CreatePatients < ActiveRecord::Migration[8.0]
  def change
    create_table :patients do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :document, null: false
      t.date :birth_date, null: false
      t.string :phone, null: false

      t.timestamps
    end

    add_index :patients, :document, unique: true
  end
end
