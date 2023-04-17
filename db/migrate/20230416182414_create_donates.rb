class CreateDonates < ActiveRecord::Migration[7.0]
  def change
    create_table :donates do |t|
      t.string :name
      t.string :feedback
      t.integer :amount

      t.timestamps
    end
  end
end
