class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.references :consultation, null: false, foreign_key: true
      t.string :sender, null: false
      t.text :body, null: false

      t.timestamps
    end

    add_check_constraint :messages, "sender IN ('user', 'doctor')", name: "messages_sender_check"
  end
end
