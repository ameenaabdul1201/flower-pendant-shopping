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
class GiftMessage < ApplicationRecord
end
