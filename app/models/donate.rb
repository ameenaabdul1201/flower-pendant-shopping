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
class Donate < ApplicationRecord
    validates :name, presence: true
    validates :feedback, presence: true
end
