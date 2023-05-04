class CreateRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :requests do |t|
      t.string :fullname
      t.string :flower
      t.string :shape
      t.string :size

      t.timestamps
    end
  end
end
