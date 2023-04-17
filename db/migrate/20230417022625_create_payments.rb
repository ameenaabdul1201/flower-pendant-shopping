class CreatePayments < ActiveRecord::Migration[7.0]
  def change
    create_table :payments do |t|
      t.integer :card_number
      t.string :cardholder_name
      t.date :expiration_date
      t.integer :security_number

      t.timestamps
    end
  end
end
