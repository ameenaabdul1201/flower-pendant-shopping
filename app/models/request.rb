# == Schema Information
#
# Table name: requests
#
#  id         :bigint           not null, primary key
#  comment    :string           default("Under processing")
#  flower     :string
#  fullname   :string
#  shape      :string
#  size       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Request < ApplicationRecord
end
