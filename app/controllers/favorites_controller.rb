class FavoritesController < ApplicationController
     before_action :authenticate_user!

  def index
  @products = current_user.favorite_products
  end
  
  def create
  @favorite = current_user.favorites.find_or_create_by(product_id: params[:product_id])

  redirect_back fallback_location: root_path
end

def destroy
  @favorite = current_user.favorites.find(params[:id])

  @favorite.destroy

  redirect_back fallback_location: root_path
end


end
