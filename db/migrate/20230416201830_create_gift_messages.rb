class CreateGiftMessages < ActiveRecord::Migration[7.0]
  def change
    create_table :gift_messages do |t|
      t.string :recipient_name
      t.string :gift_message

      t.timestamps
    end
  end
end
