class Book < ApplicationRecord
    has_many :line_items
    has_many :order_details
    has_many :orders, through: :order_details

    
end
