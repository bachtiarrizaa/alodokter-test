class CreateDoctors < ActiveRecord::Migration[8.1]
  def change
    create_table :doctors do |t|
      t.string :name, null: false
      t.string :specialty, null: false

      t.timestamps
    end

    add_index :doctors, :specialty
  end
end
