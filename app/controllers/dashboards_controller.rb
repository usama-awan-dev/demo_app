class DashboardsController < ApplicationController
  before_action :authenticate_user!

  def index
    @product = Product.new

    @products = Product.all

    if params[:search].present?
      @products = @products.where("name LIKE ?", "%#{params[:search]}%")
    end

    if params[:category_id].present?
      @products = @products.where(category_id: params[:category_id])
    end

    if params[:sort].present?
      case params[:sort]
      when "newest"
        @products = @products.order(created_at: :desc)

      when "oldest"
        @products = @products.order(created_at: :asc)

      when "name_asc"
        @products = @products.order(name: :asc)

      when "name_desc"
        @products = @products.order(name: :desc)
      end
    end
  end
end