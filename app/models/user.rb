class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one :cart, dependent: :destroy
  has_many :reviews
  has_many :products
  has_many :categories
  has_many :favorites, dependent: :destroy
  has_many :favorite_products, through: :favorites, source: :product
  has_many :orders, dependent: :destroy

  def admin?
    role == "admin"
  end

  def seller?
    role == "seller"
  end

  # This creates a readable name for ActiveAdmin
  def display_name
  "#{first_name} #{last_name}"
end
end