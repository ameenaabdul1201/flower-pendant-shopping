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
class BirthMonth < ApplicationRecord
    validates :title, presence: true
end
