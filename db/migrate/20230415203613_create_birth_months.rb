class CreateBirthMonths < ActiveRecord::Migration[7.0]
  def change
    create_table :birth_months do |t|
      t.string :month
      t.string :shape
      t.string :size
      t.string :message

      t.timestamps
    end
  end
end
