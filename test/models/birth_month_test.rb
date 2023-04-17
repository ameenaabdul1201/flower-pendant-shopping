# == Schema Information
#
# Table name: birth_months
#
#  id         :bigint           not null, primary key
#  message    :string
#  month      :string
#  shape      :string
#  size       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
require "test_helper"

class BirthMonthTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
