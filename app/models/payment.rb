# == Schema Information
#
# Table name: payments
#
#  id              :bigint           not null, primary key
#  card_number     :integer
#  cardholder_name :string
#  expiration_date :date
#  security_number :integer
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
class Payment < ApplicationRecord
end
