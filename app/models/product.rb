class Product < ApplicationRecord

def self.ransackable_associations(auth_object = nil)
  ["cart_items", "carts", "category", "favorites", "order_items", "reviews", "user"]
end
def self.ransackable_attributes(auth_object = nil)
  ["category_id", "created_at", "id", "name", "price", "updated_at", "user_id", "image_attachment_id"]
end
    has_many :reviews, dependent: :destroy
    belongs_to :category
    belongs_to :user
    has_one_attached :image
    has_many :favorites, dependent: :destroy
    has_many :cart_items, dependent: :destroy
    has_many :carts, through: :cart_items
    has_many :order_items
end 
