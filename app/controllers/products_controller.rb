class ProductsController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_product_management!, only: [:new, :create, :edit, :update, :destroy]
  before_action :set_product, only: [:show]
  before_action :set_owned_product, only: [:edit, :update, :destroy]
  
 
  def new
        @product = current_user.products.new
  end

  def create
      @product=current_user.products.new(product_params)
      if@product.save
      redirect_to products_path
      else
       render :new
      end
  end
  
  def index
    @products = Product.all
  end

  def edit

  end

  def show
    @review=@product.reviews.new
  end

  def update
   if @product.update(product_params)
     redirect_to products_path
   else
       render :edit
   end

  end

  def destroy

    @product.destroy
    redirect_to products_path

  end





  private

def product_params

  params.require(:product).permit(:name,:category_id,:image,:price)

end

def set_product

 @product=Product.find(params[:id])

end

def authorize_product_management!
  unless current_user.admin? || current_user.seller?
    redirect_to products_path, alert: "You are not allowed to manage products."
  end
end

def set_owned_product
  if current_user.admin?
    @product = Product.find(params[:id])
  else
    @product = current_user.products.find(params[:id])
  end
rescue ActiveRecord::RecordNotFound
  redirect_to products_path, alert: "You cannot edit or delete another seller's product."
end

end
