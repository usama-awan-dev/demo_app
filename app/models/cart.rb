class Cart < ApplicationRecord
  belongs_to :user
  has_many :cart_items, dependent: :destroy

   def total_price
    cart_items.sum do |item|
      item.product.price.to_d * item.quantity
    end
  end
end
