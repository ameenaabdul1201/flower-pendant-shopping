# == Schema Information
#
# Table name: gift_messages
#
#  id             :bigint           not null, primary key
#  gift_message   :string
#  recipient_name :string
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#
require "test_helper"

class GiftMessageTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
