class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_review, only:[:show,:destroy,:edit,:update]
  
  def new 
    @review=current_user.reviews.new
  end
  
  def create
    @review=current_user.reviews.new(review_params)
         
    if @review.save
      #  debugger 
      redirect_to product_path(@review.product)
    else
         render :new
    end
  end

   def update
    if@review.update(review_params)
      
      redirect_to products_path

    else
      render :edit

   end
  
   end


  
  def index

    
  end

  def show
  end

  def edit
  end

def destroy
  product = @review.product
  @review.destroy
  redirect_to product_path(product)
end

  private

  def review_params

    params.require(:review).permit(:name, :product_id)

  end

def set_review

  @review=current_user.reviews.find(params[:id])

end

end
