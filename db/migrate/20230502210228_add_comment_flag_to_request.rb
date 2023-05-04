class AddCommentFlagToRequest < ActiveRecord::Migration[7.0]
  def change
    add_column :requests, :comment, :string, default: 'Under processing'
  end
end
