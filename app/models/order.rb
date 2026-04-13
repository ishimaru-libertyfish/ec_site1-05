class Order < ApplicationRecord
    belongs_to :user
    has_many :order_details, dependent: :destroy, inverse_of: :order
    has_many :books, through: :order_details
   
    validates :delivery_address, presence: true
end
