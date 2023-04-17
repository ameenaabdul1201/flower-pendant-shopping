# == Schema Information
#
# Table name: donates
#
#  id         :bigint           not null, primary key
#  amount     :integer
#  feedback   :string
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
require "test_helper"

class DonateTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
