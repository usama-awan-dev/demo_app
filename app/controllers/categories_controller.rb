
class CategoriesController < ApplicationController
  before_action :authenticate_user!
  before_action :authorize_category_management!, except: [:index, :show]
  before_action :set_category, only: [:show, :destroy, :edit, :update]

  def new
    @category = current_user.categories.new
  end

  def create
    @category = current_user.categories.new(category_params)

    if @category.save
      redirect_to categories_path
    else
      render :new
    end
  end

  def index
    @categories = Category.all
  end

  def show
  end

  def edit
  end

  def update
    if @category.update(category_params)
      redirect_to categories_path
    else
      render :edit
    end
  end

  def destroy
    @category.destroy
    redirect_to categories_path
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end
  
  def authorize_category_management!
  unless current_user.admin? || current_user.seller?
    redirect_to categories_path, alert: "You are not allowed to manage categories."
  end
  end

  def set_owned_product
  if current_user.role == "admin"
    @product = Product.find(params[:id])
  else
    @product = current_user.products.find(params[:id])
  end
end

end
