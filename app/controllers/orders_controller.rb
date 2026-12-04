
class OrdersController < ApplicationController
  before_action :authenticate_user!

  # Display checkout page
  def new
    @cart = current_user.cart

    if @cart.nil? || @cart.cart_items.empty?
      redirect_to cart_path,
                  alert: "Your shopping cart is empty."
    end
  end

  def index
  @orders = current_user.orders
  end

  # Create a new order
  def create
    @cart = current_user.cart

    if @cart.nil? || @cart.cart_items.empty?
      redirect_to cart_path,
                  alert: "Your shopping cart is empty."

    else
      @order = current_user.orders.new(
        total_price: @cart.total_price,
        status: "pending"
      )

      if @order.save

        @cart.cart_items.each do |item|

          @order.order_items.create(
            product: item.product,
            quantity: item.quantity,
            price: item.product.price
          )

        end

        @cart.cart_items.destroy_all

        redirect_to order_path(@order),
                    notice: "Your order has been placed successfully!"

      else

        redirect_to cart_path,
                    alert: "Could not place your order."

      end
    end
  end

  # Display order confirmation
  def show
    @order = current_user.orders.find(params[:id])
  end

end
