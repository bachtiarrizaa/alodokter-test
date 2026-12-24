class CreateConsultations < ActiveRecord::Migration[8.1]
  def change
    create_table :consultations do |t|
      t.references :doctor, null: false, foreign_key: true
      t.datetime :last_activity_at, null: false
      t.datetime :ended_at

      t.timestamps
    end
  end
end
