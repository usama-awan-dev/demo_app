class CartItemsController < ApplicationController
  before_action :authenticate_user!

  # Add product to cart
  def create
    @cart = current_user.cart || current_user.create_cart

    selected_quantity = params[:quantity].to_i

    selected_quantity = 1 if selected_quantity < 1

    @cart_item = @cart.cart_items.find_or_initialize_by(
      product_id: params[:product_id]
    )

    @cart_item.quantity ||= 0
    @cart_item.quantity += selected_quantity

    if @cart_item.save
      redirect_back fallback_location: root_path,
                    notice: "Product added to cart!"
    else
      redirect_back fallback_location: root_path,
                    alert: "Could not add product."
    end
  end

  # Update cart item quantity
  def update
    @cart_item = current_user.cart.cart_items.find(params[:id])

    new_quantity = @cart_item.quantity + params[:change].to_i

    if new_quantity >= 1
      @cart_item.update(quantity: new_quantity)
    end

    redirect_to cart_path
  end



  def destroy
  @cart_item = current_user.cart.cart_items.find(params[:id])

  @cart_item.destroy

  redirect_to cart_path, notice: "Product removed from cart."
 end

end