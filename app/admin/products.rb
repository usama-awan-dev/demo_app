ActiveAdmin.register Product do

  config.filters = false

  permit_params :name, :price, :category_id, :user_id

  form do |f|
    f.inputs "Product Details" do
      f.input :name
      f.input :price
      f.input :category
      f.input :user
    end

    f.actions
  end

end