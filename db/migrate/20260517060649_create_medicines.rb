class CreateMedicines < ActiveRecord::Migration[7.2]
  def change
    create_table :medicines do |t|
      t.references :user, null: false, foreign_key: true
      t.string :medicine_name
      t.decimal :dosage
      t.string :dosage_time

      t.timestamps
    end
  end
end
